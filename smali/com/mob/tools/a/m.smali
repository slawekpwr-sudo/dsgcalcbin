.class public Lcom/mob/tools/a/m;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/mob/tools/a/m;


# instance fields
.field private volatile b:Landroid/content/Context;

.field private volatile c:Lcom/mob/tools/a/l;

.field private volatile d:Lcom/mob/tools/a/l;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 6
    new-instance v0, Lcom/mob/tools/a/m;

    invoke-direct {v0}, Lcom/mob/tools/a/m;-><init>()V

    sput-object v0, Lcom/mob/tools/a/m;->a:Lcom/mob/tools/a/m;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/mob/tools/a/m;
    .locals 1

    .line 12
    sget-object v0, Lcom/mob/tools/a/m;->a:Lcom/mob/tools/a/m;

    iget-object v0, v0, Lcom/mob/tools/a/m;->b:Landroid/content/Context;

    if-nez v0, :cond_0

    if-eqz p0, :cond_0

    .line 13
    sget-object v0, Lcom/mob/tools/a/m;->a:Lcom/mob/tools/a/m;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    iput-object p0, v0, Lcom/mob/tools/a/m;->b:Landroid/content/Context;

    .line 15
    :cond_0
    sget-object p0, Lcom/mob/tools/a/m;->a:Lcom/mob/tools/a/m;

    return-object p0
.end method


# virtual methods
.method public a()Lcom/mob/tools/a/l;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mob/tools/a/m;->c:Lcom/mob/tools/a/l;

    if-nez v0, :cond_0

    .line 24
    invoke-virtual {p0}, Lcom/mob/tools/a/m;->b()Lcom/mob/tools/a/l;

    move-result-object v0

    return-object v0

    .line 26
    :cond_0
    iget-object v0, p0, Lcom/mob/tools/a/m;->c:Lcom/mob/tools/a/l;

    return-object v0
.end method

.method public a(Lcom/mob/tools/a/l;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/mob/tools/a/m;->c:Lcom/mob/tools/a/l;

    return-void
.end method

.method public b()Lcom/mob/tools/a/l;
    .locals 2

    .line 30
    iget-object v0, p0, Lcom/mob/tools/a/m;->d:Lcom/mob/tools/a/l;

    if-nez v0, :cond_0

    .line 31
    new-instance v0, Lcom/mob/tools/a/e;

    iget-object v1, p0, Lcom/mob/tools/a/m;->b:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/mob/tools/a/e;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mob/tools/a/m;->d:Lcom/mob/tools/a/l;

    .line 33
    :cond_0
    iget-object v0, p0, Lcom/mob/tools/a/m;->d:Lcom/mob/tools/a/l;

    return-object v0
.end method
