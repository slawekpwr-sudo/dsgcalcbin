.class public Lcom/umeng/union/internal/y;
.super Ljava/lang/Object;
.source "UMUnionCore.java"


# static fields
.field private static a:Landroid/app/Application;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Landroid/content/Context;
    .locals 2

    .line 3
    sget-object v0, Lcom/umeng/union/internal/y;->a:Landroid/app/Application;

    if-eqz v0, :cond_0

    return-object v0

    .line 6
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "context is null! make sure UMUnionSdk.init(...) be called"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/umeng/union/internal/y;->b(Landroid/content/Context;)V

    .line 2
    invoke-static {p0}, Lcom/umeng/union/internal/j;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 1
    sget-object v0, Lcom/umeng/union/internal/y;->a:Landroid/app/Application;

    if-nez v0, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    sput-object v0, Lcom/umeng/union/internal/y;->a:Landroid/app/Application;

    const-string v0, "u"

    const-string v1, "1.2.1"

    .line 3
    invoke-static {v0, v1}, Lcom/umeng/union/internal/w0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_0
    invoke-static {p0}, Lcom/umeng/union/internal/j;->b(Landroid/content/Context;)V

    return-void

    .line 6
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "context can\'t be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
