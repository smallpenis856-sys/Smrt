import android.content.Context;
import android.content.ContextWrapper;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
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
        FrameLayout capsule=new Capsule(getContext(),glass,row);
        capsule.addView(glass,new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT,LayoutParams.MATCH_PARENT,Gravity.CENTER));
        capsule.addView(row,new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT,LayoutParams.WRAP_CONTENT,Gravity.CENTER));
        addView(capsule,new FrameLayout.LayoutParams(LayoutParams.WRAP_CONTENT,LayoutParams.WRAP_CONTENT,Gravity.CENTER));
        OnClickListener openSearch=new OnClickListener() { @Override public void onClick(View v) {
            if (editMode) return;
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

    // The native glass uses MATCH_PARENT: measure the small foreground first so the
    // backdrop cannot expand the pill to the full screen width.
    private static final class Capsule extends FrameLayout {
        private final View glass, row;
        Capsule(Context context, View glass, View row) {super(context);this.glass=glass;this.row=row;}
        @Override protected void onMeasure(int widthSpec,int heightSpec) {
            row.measure(getChildMeasureSpec(widthSpec,0,LayoutParams.WRAP_CONTENT),
                    getChildMeasureSpec(heightSpec,0,LayoutParams.WRAP_CONTENT));
            int width=resolveSize(row.getMeasuredWidth(),widthSpec);
            int height=resolveSize(row.getMeasuredHeight(),heightSpec);
            glass.measure(MeasureSpec.makeMeasureSpec(width,MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(height,MeasureSpec.EXACTLY));
            setMeasuredDimension(width,height);
        }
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
        setY(y);setVisibility(VISIBLE);
    }
}
