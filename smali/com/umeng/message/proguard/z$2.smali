.class Lcom/umeng/message/proguard/z$2;
.super Ljava/lang/Object;
.source "UPushNotifyModel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/z;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/umeng/message/proguard/z;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/z;Ljava/lang/String;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/umeng/message/proguard/z$2;->b:Lcom/umeng/message/proguard/z;

    iput-object p2, p0, Lcom/umeng/message/proguard/z$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 96
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/common/UmengMessageDeviceConfig;->isOnline(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    iget-object v0, p0, Lcom/umeng/message/proguard/z$2;->b:Lcom/umeng/message/proguard/z;

    iget-object v1, p0, Lcom/umeng/message/proguard/z$2;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/umeng/message/proguard/z;->a(Lcom/umeng/message/proguard/z;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "Notify"

    .line 100
    invoke-static {v0, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    :goto_0
    return-void
.end method
