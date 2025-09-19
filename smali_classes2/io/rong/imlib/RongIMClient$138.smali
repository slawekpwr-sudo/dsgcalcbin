.class Lio/rong/imlib/RongIMClient$138;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->getPushLanguage(Lio/rong/imlib/RongIMClient$ResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Lio/rong/imlib/RongIMClient$ResultCallback;)V
    .locals 0

    .line 9917
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$138;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$138;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 9922
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$138;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/RongIMClient$PushSettings;->PUSH_SETTINGS_LANGUAGE:Lio/rong/imlib/RongIMClient$PushSettings;

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient$PushSettings;->getValue()I

    move-result v1

    invoke-interface {v0, v1}, Lio/rong/imlib/IHandler;->getPushSetting(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 9924
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    const-string v0, ""

    :goto_0
    if-nez v0, :cond_0

    .line 9927
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$138;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    sget-object v1, Lio/rong/imlib/RongIMClient$ErrorCode;->UNKNOWN:Lio/rong/imlib/RongIMClient$ErrorCode;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onFail(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    goto :goto_1

    .line 9928
    :cond_0
    sget-object v1, Lio/rong/imlib/RongIMClient$PushLanguage;->EN_US:Lio/rong/imlib/RongIMClient$PushLanguage;

    invoke-virtual {v1}, Lio/rong/imlib/RongIMClient$PushLanguage;->getMsg()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9929
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$138;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    sget-object v1, Lio/rong/imlib/RongIMClient$PushLanguage;->EN_US:Lio/rong/imlib/RongIMClient$PushLanguage;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    goto :goto_1

    .line 9931
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$138;->val$callback:Lio/rong/imlib/RongIMClient$ResultCallback;

    sget-object v1, Lio/rong/imlib/RongIMClient$PushLanguage;->ZH_CN:Lio/rong/imlib/RongIMClient$PushLanguage;

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongIMClient$ResultCallback;->onCallback(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method
