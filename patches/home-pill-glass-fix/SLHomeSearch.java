import android.content.Context;
import android.content.ContextWrapper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import ginlemon.flower.HomeScreen;

/** Small home-only search pill. Anchors to the existing dock/indicator without changing their layout. */
public final class SLHomeSearch extends FrameLayout implements View.OnLayoutChangeListener {
    private static final String TAG="sl_home_search_pill_v1";
    private final FrameLayout root;
    private final View dock, indicator, editOverlay;
    private boolean editMode;
    private long hiddenUntil; // The panel needs a moment to appear before the pill may return.
    private boolean panelFadePosted;

    public static void install(FrameLayout root, View dock, View indicator, View editOverlay) {
        if (root.findViewWithTag(TAG)!=null) return;
        SLHomeSearch pill=new SLHomeSearch(root,dock,indicator,editOverlay);
        FrameLayout.LayoutParams p=new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT,LayoutParams.WRAP_CONTENT,Gravity.TOP|Gravity.CENTER_HORIZONTAL);
        root.addView(pill,p);
    }
    public static void editVisibility(View overlay, int visibility) {
        if (!(overlay.getParent() instanceof ViewGroup)) return;
        View found=((ViewGroup)overlay.getParent()).findViewWithTag(TAG);
        if (found instanceof SLHomeSearch) {
            SLHomeSearch pill=(SLHomeSearch)found;
            pill.editMode=visibility==View.VISIBLE;
            pill.position();
        }
    }
    private SLHomeSearch(FrameLayout root, View dock, View indicator, View overlay) {
        super(root.getContext()); this.root=root;this.dock=dock;this.indicator=indicator;editOverlay=overlay;
        setTag(TAG);setMinimumWidth(dp(96));setMinimumHeight(dp(48));
        setClickable(true);setFocusable(true);
        String label=getContext().getString(0x7f1306ba);
        setContentDescription(label);
        // Inflate the same native glass wrapper used by the All Apps search bar.
        // Its widget is tagged all_apps_search so it never overwrites the real home style.
        ViewGroup glass=(ViewGroup)LayoutInflater.from(getContext()).inflate(0x7f0d001d,root,false);
        View widget=glass.getChildAt(0);
        LinearLayout row=(LinearLayout)glass.getChildAt(1);
        glass.removeView(row);
        row.removeViewAt(2); // The reference pill has no microphone.
        ImageView icon=(ImageView)row.getChildAt(0);
        LinearLayout.LayoutParams iconParams=new LinearLayout.LayoutParams(dp(13),dp(13));
        icon.setLayoutParams(iconParams);
        TextView text=(TextView)row.getChildAt(1);
        LinearLayout.LayoutParams textParams=new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT,LayoutParams.WRAP_CONTENT);
        textParams.setMarginStart(dp(4));text.setLayoutParams(textParams);
        text.setTextSize(12);text.setSingleLine(true);text.setIncludeFontPadding(false);
        row.setGravity(Gravity.CENTER);row.setPadding(dp(10),dp(4),dp(10),dp(4));row.setMinimumHeight(dp(28));
        row.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        glass.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        // This existing launcher card suppresses the native search-provider logo
        // while preserving the Smart Search glass and measuring it behind the row.
        SLGlassCard capsule=new SLGlassCard(getContext());
        capsule.setGlass(glass);
        capsule.addView(row,new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT,LayoutParams.WRAP_CONTENT,Gravity.CENTER));
        addView(capsule,new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT,LayoutParams.WRAP_CONTENT,Gravity.CENTER));
        OnClickListener openSearch=new OnClickListener() { @Override public void onClick(View v) {
            if (editMode) return;
            animate().cancel();
            hiddenUntil=SystemClock.uptimeMillis()+450;
            animate().translationY(dp(16)).alpha(0f).setDuration(170)
                    .setInterpolator(new DecelerateInterpolator())
                    .withEndAction(new Runnable(){ @Override public void run(){ setVisibility(INVISIBLE); fadePanelIn(); }})
                    .start();
            Context c=getContext();
            while (c instanceof ContextWrapper && !(c instanceof HomeScreen)) {
                Context next=((ContextWrapper)c).getBaseContext();if (next==c) return;c=next;
            }
            if (c instanceof HomeScreen) ((HomeScreen)c).H();
        }};
        setOnClickListener(openSearch);
        row.setOnClickListener(openSearch);
        widget.setOnClickListener(openSearch);
        setVisibility(INVISIBLE);
    }

    private int dp(float value) { return Math.round(value*getResources().getDisplayMetrics().density); }
    @Override public CharSequence getAccessibilityClassName() { return "android.widget.Button"; }
    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        root.addOnLayoutChangeListener(this);dock.addOnLayoutChangeListener(this);indicator.addOnLayoutChangeListener(this);
        editMode=editOverlay.getVisibility()==VISIBLE;
        post(new Runnable(){@Override public void run(){position();}});
    }
    @Override protected void onDetachedFromWindow() {
        root.removeOnLayoutChangeListener(this);dock.removeOnLayoutChangeListener(this);indicator.removeOnLayoutChangeListener(this);
        super.onDetachedFromWindow();
    }
    @Override public void onLayoutChange(View v,int l,int t,int r,int b,int ol,int ot,int oright,int ob) { position(); }
    private void position() {
        if (!isAttachedToWindow() || editMode || dock.getVisibility()!=VISIBLE) {setVisibility(INVISIBLE);return;}
        int min=dp(56);
        int dockTop=dock.getTop();
        int indicatorTop=indicator.getVisibility()==VISIBLE && indicator.getHeight()>0 ? indicator.getTop() : -1;
        int y=SLPillPosition.top(root.getHeight(),dockTop,indicatorTop,getMeasuredHeight(),dp(2),min);
        if (y<0) {setVisibility(INVISIBLE);return;}
        setY(y);
        if (SystemClock.uptimeMillis()<hiddenUntil) { setVisibility(INVISIBLE); return; }
        boolean wasHidden=getVisibility()!=VISIBLE;
        setVisibility(VISIBLE);
        if (wasHidden) {
            setAlpha(0f);setTranslationY(dp(6));
            animate().alpha(1f).translationY(0f).setDuration(160)
                    .setInterpolator(new DecelerateInterpolator()).start();
        }
    }

    /** Fade the native search panel in instead of letting it pop. Resets alpha when it finishes. */
    private void fadePanelIn() {
        if (panelFadePosted) return;
        panelFadePosted=true;
        final View decor=getRootView();
        final long deadline=SystemClock.uptimeMillis()+700;
        final ViewTreeObserver.OnGlobalLayoutListener listener=new ViewTreeObserver.OnGlobalLayoutListener() {
            @Override public void onGlobalLayout() {
                View panel=findPanel(decor);
                if (panel!=null && panel.getVisibility()==VISIBLE && panel.getAlpha()==1f) {
                    panel.setAlpha(0f);
                    panel.animate().alpha(1f).setDuration(180)
                            .setInterpolator(new DecelerateInterpolator())
                            .withEndAction(new Runnable(){ @Override public void run(){ panel.setAlpha(1f); }})
                            .start();
                    decor.postDelayed(new Runnable(){ @Override public void run(){ panel.setAlpha(1f); } },260);
                    stop(this,decor);
                } else if (SystemClock.uptimeMillis()>deadline) {
                    stop(this,decor);
                }
            }
        };
        decor.getViewTreeObserver().addOnGlobalLayoutListener(listener);
        // Never leave the panel or the pill hidden if a layout never arrives.
        decor.postDelayed(new Runnable(){ @Override public void run(){ stop(listener,decor);position(); } }, 900);
    }
    private void stop(ViewTreeObserver.OnGlobalLayoutListener listener, View decor) {
        ViewTreeObserver observer=decor.getViewTreeObserver();
        if (observer.isAlive()) observer.removeOnGlobalLayoutListener(listener);
        panelFadePosted=false;
    }
    private View findPanel(View v) {
        if (v==null) return null;
        if (v.getClass().getName().endsWith(".searchPanel.SearchPanel")) return v;
        if (v instanceof ViewGroup) {
            ViewGroup group=(ViewGroup)v;
            for (int i=0;i<group.getChildCount();i++) { View found=findPanel(group.getChildAt(i)); if (found!=null) return found; }
        }
        return null;
    }
}
