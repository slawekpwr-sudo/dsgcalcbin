.class Lcom/umeng/message/proguard/x$2;
.super Ljava/lang/Object;
.source "UmengInAppMessageTracker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/x;->a(Ljava/lang/String;Lcom/umeng/message/inapp/IUmengInAppMessageCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/umeng/message/inapp/IUmengInAppMessageCallback;

.field final synthetic c:Lcom/umeng/message/proguard/x;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/x;Ljava/lang/String;Lcom/umeng/message/inapp/IUmengInAppMessageCallback;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/umeng/message/proguard/x$2;->c:Lcom/umeng/message/proguard/x;

    iput-object p2, p0, Lcom/umeng/message/proguard/x$2;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/proguard/x$2;->b:Lcom/umeng/message/inapp/IUmengInAppMessageCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "label"

    .line 108
    invoke-static {}, Lcom/umeng/message/proguard/x;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "get card message begin"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v1, v3, v2}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 111
    :try_start_0
    iget-object v2, p0, Lcom/umeng/message/proguard/x$2;->c:Lcom/umeng/message/proguard/x;

    invoke-static {v2}, Lcom/umeng/message/proguard/x;->a(Lcom/umeng/message/proguard/x;)Lorg/json/JSONObject;

    move-result-object v2

    .line 112
    iget-object v4, p0, Lcom/umeng/message/proguard/x$2;->a:Ljava/lang/String;

    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    sget-object v4, Lcom/umeng/message/MsgConstant;->CARD_MSG_ENDPOINT:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/umeng/message/common/impl/JUTrack;->sendRequest(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-string v5, "success"

    if-eqz v4, :cond_0

    .line 114
    :try_start_1
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "ok"

    invoke-static {v6, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 115
    invoke-static {}, Lcom/umeng/message/proguard/x;->a()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "get card message success"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-static {v5, v3, v6}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    const-string v3, "data"

    .line 116
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "pduration"

    .line 117
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    sput v4, Lcom/umeng/message/inapp/InAppMessageManager;->b:I

    const-string v4, "sduration"

    .line 118
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    sput v4, Lcom/umeng/message/inapp/InAppMessageManager;->c:I

    const-string v4, "card"

    .line 119
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 120
    iget-object v4, p0, Lcom/umeng/message/proguard/x$2;->b:Lcom/umeng/message/inapp/IUmengInAppMessageCallback;

    new-instance v5, Lcom/umeng/message/entity/UInAppMessage;

    invoke-direct {v5, v3}, Lcom/umeng/message/entity/UInAppMessage;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v4, v5}, Lcom/umeng/message/inapp/IUmengInAppMessageCallback;->onCardMessage(Lcom/umeng/message/entity/UInAppMessage;)V

    .line 121
    iget-object v3, p0, Lcom/umeng/message/proguard/x$2;->c:Lcom/umeng/message/proguard/x;

    invoke-static {v3}, Lcom/umeng/message/proguard/x;->b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v3

    const-string v4, ""

    .line 122
    invoke-virtual {v2, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-virtual {v3, v0}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_0
    if-eqz v4, :cond_1

    .line 123
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "fail"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "error"

    .line 124
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "no message"

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 126
    iget-object v0, p0, Lcom/umeng/message/proguard/x$2;->c:Lcom/umeng/message/proguard/x;

    invoke-static {v0}, Lcom/umeng/message/proguard/x;->b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/umeng/message/proguard/x$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/umeng/message/inapp/InAppMessageManager;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 127
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v2, :cond_2

    .line 129
    :try_start_2
    new-instance v2, Lcom/umeng/message/entity/UInAppMessage;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Lcom/umeng/message/entity/UInAppMessage;-><init>(Lorg/json/JSONObject;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 131
    :try_start_3
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_2

    .line 134
    new-instance v0, Ljava/io/File;

    iget-object v3, p0, Lcom/umeng/message/proguard/x$2;->c:Lcom/umeng/message/proguard/x;

    invoke-static {v3}, Lcom/umeng/message/proguard/x;->b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;

    move-result-object v3

    iget-object v2, v2, Lcom/umeng/message/entity/UInAppMessage;->msg_id:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/umeng/message/proguard/l;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 135
    iget-object v2, p0, Lcom/umeng/message/proguard/x$2;->c:Lcom/umeng/message/proguard/x;

    invoke-static {v2}, Lcom/umeng/message/proguard/x;->b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Ljava/io/File;)V

    .line 136
    iget-object v0, p0, Lcom/umeng/message/proguard/x$2;->c:Lcom/umeng/message/proguard/x;

    invoke-static {v0}, Lcom/umeng/message/proguard/x;->b(Lcom/umeng/message/proguard/x;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/umeng/message/inapp/InAppMessageManager;->getInstance(Landroid/content/Context;)Lcom/umeng/message/inapp/InAppMessageManager;

    move-result-object v0

    iget-object v2, p0, Lcom/umeng/message/proguard/x$2;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/inapp/InAppMessageManager;->a(Lcom/umeng/message/entity/UInAppMessage;Ljava/lang/String;)V

    goto :goto_1

    .line 140
    :cond_1
    iget-object v0, p0, Lcom/umeng/message/proguard/x$2;->b:Lcom/umeng/message/inapp/IUmengInAppMessageCallback;

    invoke-interface {v0, v1}, Lcom/umeng/message/inapp/IUmengInAppMessageCallback;->onCardMessage(Lcom/umeng/message/entity/UInAppMessage;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 143
    iget-object v2, p0, Lcom/umeng/message/proguard/x$2;->b:Lcom/umeng/message/inapp/IUmengInAppMessageCallback;

    invoke-interface {v2, v1}, Lcom/umeng/message/inapp/IUmengInAppMessageCallback;->onCardMessage(Lcom/umeng/message/entity/UInAppMessage;)V

    .line 144
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method
