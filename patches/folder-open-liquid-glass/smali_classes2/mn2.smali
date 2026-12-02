.class public abstract Lmn2;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lgn2;

.field public static final b:Lgn2;

.field public static final c:Lgn2;

.field public static final d:Lgn2;

.field public static final e:Lgn2;

.field public static final f:Lgn2;

.field public static final g:Lgn2;

.field public static final h:Lgn2;

.field public static final i:Lhn2;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lgn2;

    const-string v1, "icons/monochrome"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lgn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->a:Lgn2;

    new-instance v0, Lgn2;

    const-string v1, "icons/home/cache_v2"

    invoke-direct {v0, v1, v2}, Lgn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->b:Lgn2;

    new-instance v0, Lgn2;

    const-string v1, "icons/home/custom"

    const/4 v3, 0x6

    invoke-direct {v0, v1, v3}, Lgn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->c:Lgn2;

    new-instance v0, Lgn2;

    const-string v1, "icons/home/original"

    invoke-direct {v0, v1, v3}, Lgn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->d:Lgn2;

    new-instance v0, Lgn2;

    const-string v1, "icons/drawer/cache"

    invoke-direct {v0, v1, v2}, Lgn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->e:Lgn2;

    new-instance v0, Lgn2;

    const-string v1, "icons/drawer/custom"

    invoke-direct {v0, v1, v3}, Lgn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->f:Lgn2;

    new-instance v0, Lgn2;

    const-string v1, "icons/drawer/original"

    invoke-direct {v0, v1, v3}, Lgn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->g:Lgn2;

    new-instance v0, Lgn2;

    const-string v1, "icons/categories"

    invoke-direct {v0, v1, v3}, Lgn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->h:Lgn2;

    new-instance v0, Lhn2;

    const-string v1, "BubbleBitmap"

    invoke-direct {v0, v1, v3}, Lhn2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lmn2;->i:Lhn2;

    return-void
.end method

.method public static a()Lhn2;
    .locals 2

    const/4 v1, 0x2

    sget-object v0, Lmn2;->i:Lhn2;

    return-object v0
.end method

.method public static b()Lgn2;
    .locals 2

    const/4 v1, 0x7

    sget-object v0, Lmn2;->h:Lgn2;

    return-object v0
.end method

.method public static c()Lgn2;
    .locals 2

    sget-object v0, Lmn2;->e:Lgn2;

    return-object v0
.end method

.method public static d()Lgn2;
    .locals 2

    const/4 v1, 0x7

    sget-object v0, Lmn2;->f:Lgn2;

    const/4 v1, 0x1

    return-object v0
.end method

.method public static e()Lgn2;
    .locals 2

    const/4 v1, 0x2

    sget-object v0, Lmn2;->g:Lgn2;

    return-object v0
.end method

.method public static f()Lgn2;
    .locals 2

    sget-object v0, Lmn2;->b:Lgn2;

    const/4 v1, 0x2

    return-object v0
.end method

.method public static g()Lgn2;
    .locals 2

    const/4 v1, 0x3

    sget-object v0, Lmn2;->c:Lgn2;

    return-object v0
.end method

.method public static h()Lgn2;
    .locals 2

    sget-object v0, Lmn2;->d:Lgn2;

    const/4 v1, 0x5

    return-object v0
.end method

.method public static i()Lgn2;
    .locals 2

    const/4 v1, 0x4

    sget-object v0, Lmn2;->a:Lgn2;

    const/4 v1, 0x6

    return-object v0
.end method
