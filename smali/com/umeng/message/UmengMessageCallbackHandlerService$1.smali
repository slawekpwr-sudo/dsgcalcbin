.class Lcom/umeng/message/UmengMessageCallbackHandlerService$1;
.super Ljava/lang/Object;
.source "UmengMessageCallbackHandlerService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/UmengMessageCallbackHandlerService;->a(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/umeng/message/api/UPushRegisterCallback;

.field final synthetic d:Lcom/umeng/message/UmengMessageCallbackHandlerService;


# direct methods
.method constructor <init>(Lcom/umeng/message/UmengMessageCallbackHandlerService;Landroid/content/Context;Ljava/lang/String;Lcom/umeng/message/api/UPushRegisterCallback;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->d:Lcom/umeng/message/UmengMessageCallbackHandlerService;

    iput-object p2, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->c:Lcom/umeng/message/api/UPushRegisterCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, ""

    .line 62
    :try_start_0
    iget-object v1, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/umeng/message/MessageSharedPrefs;->getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;

    move-result-object v1

    .line 63
    invoke-virtual {v1}, Lcom/umeng/message/MessageSharedPrefs;->getDeviceToken()Ljava/lang/String;

    move-result-object v0

    .line 64
    iget-object v2, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->b:Ljava/lang/String;

    if-eqz v2, :cond_0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->b:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    .line 65
    invoke-virtual {v1, v2}, Lcom/umeng/message/MessageSharedPrefs;->setRegistered(Z)V

    .line 66
    iget-object v2, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/umeng/message/MessageSharedPrefs;->setDeviceToken(Ljava/lang/String;)V

    .line 68
    iget-object v2, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/umeng/message/proguard/ab;->f:Landroid/net/Uri;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    .line 70
    invoke-virtual {v1}, Lcom/umeng/message/MessageSharedPrefs;->resetTags()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 75
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->c:Lcom/umeng/message/api/UPushRegisterCallback;

    if-eqz v1, :cond_1

    .line 76
    iget-object v2, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->b:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/umeng/message/api/UPushRegisterCallback;->onSuccess(Ljava/lang/String;)V

    .line 79
    :cond_1
    invoke-static {}, Lcom/umeng/message/proguard/s;->a()Lcom/umeng/message/proguard/s;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/umeng/message/proguard/s;->a(Ljava/lang/String;)V

    .line 80
    iget-object v0, p0, Lcom/umeng/message/UmengMessageCallbackHandlerService$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/PushAgent;->onAppStart()V

    return-void
.end method
