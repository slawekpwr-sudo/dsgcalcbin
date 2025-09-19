.class Lcom/umeng/message/proguard/z$1;
.super Ljava/lang/Object;
.source "UPushNotifyModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/z;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/proguard/z;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/z;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/umeng/message/proguard/z$1;->a:Lcom/umeng/message/proguard/z;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 62
    iget-object v0, p0, Lcom/umeng/message/proguard/z$1;->a:Lcom/umeng/message/proguard/z;

    invoke-static {v0}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/proguard/z;)Lcom/umeng/message/proguard/aa;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/proguard/aa;->a()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 64
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->isOnline(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 65
    iget-object v3, p0, Lcom/umeng/message/proguard/z$1;->a:Lcom/umeng/message/proguard/z;

    invoke-static {v3, v0}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/proguard/z;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v2, v0

    goto :goto_0

    :catchall_0
    move-exception v0

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "Notify"

    .line 68
    invoke-static {v0, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 70
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/umeng/message/proguard/z$1;->a:Lcom/umeng/message/proguard/z;

    invoke-static {v0}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/proguard/z;)Lcom/umeng/message/proguard/aa;

    move-result-object v0

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/umeng/message/proguard/aa;->c(Z)V

    return-void
.end method
