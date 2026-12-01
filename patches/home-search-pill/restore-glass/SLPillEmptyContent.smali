.class public final Lginlemon/flower/glass/SLPillEmptyContent;
.super Ljava/lang/Object;

# interfaces
.implements Lss4;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    # A full-size transparent Spacer gives the liquid-glass renderer bounds.
    check-cast p1, Lc52;
    sget-object v0, Lw67;->b:Lw67;
    const/high16 v1, 0x3f800000    # 1.0f
    invoke-static {v0, v1}, Lzfa;->d(Lz67;F)Lz67;
    move-result-object v0
    const/4 v2, 0x0
    invoke-static {v0, p1, v2}, Lw81;->a(Lz67;Lc52;I)V
    sget-object v0, Lilb;->a:Lilb;
    return-object v0
.end method
