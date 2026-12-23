.class public final LSLChecklistView$Act;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final owner:LSLChecklistView;
.field private final op:I
.field private final index:I
.field private final text:Ljava/lang/String;


# direct methods
.method public constructor <init>(LSLChecklistView;I)V
    .locals 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, LSLChecklistView$Act;->owner:LSLChecklistView;
    iput p2, p0, LSLChecklistView$Act;->op:I
    const/4 v0, -0x1
    iput v0, p0, LSLChecklistView$Act;->index:I
    const/4 v0, 0x0
    iput-object v0, p0, LSLChecklistView$Act;->text:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(LSLChecklistView;ILjava/lang/String;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, LSLChecklistView$Act;->owner:LSLChecklistView;
    iput p2, p0, LSLChecklistView$Act;->op:I
    iput-object p3, p0, LSLChecklistView$Act;->text:Ljava/lang/String;
    iput p4, p0, LSLChecklistView$Act;->index:I
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    iget v0, p0, LSLChecklistView$Act;->op:I
    const/4 v1, 0x0
    if-ne v0, v1, :n1
    iget-object v0, p0, LSLChecklistView$Act;->owner:LSLChecklistView;
    invoke-virtual {v0}, LSLChecklistView;->plusClick()V
    return-void
    :n1
    const/4 v1, 0x1
    if-ne v0, v1, :ret
    iget-object v0, p0, LSLChecklistView$Act;->owner:LSLChecklistView;
    invoke-virtual {v0}, LSLChecklistView;->undoClick()V
    :ret
    return-void
.end method

.method public run()V
    .locals 3
    iget v0, p0, LSLChecklistView$Act;->op:I
    const/4 v1, 0x3
    if-ne v0, v1, :n1
    iget-object v0, p0, LSLChecklistView$Act;->owner:LSLChecklistView;
    invoke-virtual {v0}, LSLChecklistView;->hideUndo()V
    return-void
    :n1
    const/4 v1, 0x4
    if-ne v0, v1, :n2
    iget-object v0, p0, LSLChecklistView$Act;->owner:LSLChecklistView;
    iget v1, p0, LSLChecklistView$Act;->index:I
    iget-object v2, p0, LSLChecklistView$Act;->text:Ljava/lang/String;
    invoke-virtual {v0, v1, v2}, LSLChecklistView;->finishRemove(ILjava/lang/String;)V
    return-void
    :n2
    const/4 v1, 0x5
    if-ne v0, v1, :ret
    iget-object v0, p0, LSLChecklistView$Act;->owner:LSLChecklistView;
    invoke-virtual {v0}, LSLChecklistView;->scrollEnd()V
    :ret
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1
    iget-object v0, p0, LSLChecklistView$Act;->owner:LSLChecklistView;
    invoke-virtual {v0, p2, p3}, LSLChecklistView;->editorAction(ILandroid/view/KeyEvent;)Z
    move-result v0
    return v0
.end method
