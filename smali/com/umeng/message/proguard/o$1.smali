.class Lcom/umeng/message/proguard/o$1;
.super Ljava/lang/Object;
.source "UPushActivityMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/proguard/o;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/proguard/o;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/o;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/umeng/message/proguard/o$1;->a:Lcom/umeng/message/proguard/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/umeng/message/proguard/o$1;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v0}, Lcom/umeng/message/proguard/o;->a(Lcom/umeng/message/proguard/o;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/umeng/message/proguard/o$1;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v1}, Lcom/umeng/message/proguard/o;->b(Lcom/umeng/message/proguard/o;)Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    iget-object v1, p0, Lcom/umeng/message/proguard/o$1;->a:Lcom/umeng/message/proguard/o;

    invoke-static {v1}, Lcom/umeng/message/proguard/o;->a(Lcom/umeng/message/proguard/o;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lcom/umeng/message/proguard/o;->a(Lcom/umeng/message/proguard/o;Z)Z

    return-void
.end method
