.class Lcom/umeng/message/proguard/z$4;
.super Ljava/lang/Object;
.source "UPushNotifyModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/z;->a(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/umeng/message/proguard/z;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/z;Z)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/umeng/message/proguard/z$4;->b:Lcom/umeng/message/proguard/z;

    iput-boolean p2, p0, Lcom/umeng/message/proguard/z$4;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 201
    iget-object v0, p0, Lcom/umeng/message/proguard/z$4;->b:Lcom/umeng/message/proguard/z;

    invoke-static {v0}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/proguard/z;)Lcom/umeng/message/proguard/aa;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/umeng/message/proguard/aa;->c(Z)V

    const/4 v0, 0x0

    .line 204
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->isOnline(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 205
    iget-object v2, p0, Lcom/umeng/message/proguard/z$4;->b:Lcom/umeng/message/proguard/z;

    iget-boolean v3, p0, Lcom/umeng/message/proguard/z$4;->a:Z

    invoke-static {v2, v3}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/proguard/z;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v2, v3, v0

    const-string v2, "Notify"

    .line 208
    invoke-static {v2, v3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 210
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/umeng/message/proguard/z$4;->b:Lcom/umeng/message/proguard/z;

    invoke-static {v2}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/proguard/z;)Lcom/umeng/message/proguard/aa;

    move-result-object v2

    xor-int/2addr v0, v1

    invoke-virtual {v2, v0}, Lcom/umeng/message/proguard/aa;->c(Z)V

    return-void
.end method
