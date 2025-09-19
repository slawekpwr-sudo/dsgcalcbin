.class Lcom/yanhua/femv2/model/tech/UserLoginManager$1;
.super Ljava/lang/Object;
.source "UserLoginManager.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/model/tech/UserLoginManager;->autoLogin(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 2

    .line 54
    move-object v0, p1

    check-cast v0, Lorg/json/JSONObject;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->afterLoginProcess(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 56
    :try_start_0
    check-cast p1, Lorg/json/JSONObject;

    const-string v0, "userId"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->LOGIN_USERID:I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 58
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 60
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager$1;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object p1

    .line 61
    invoke-virtual {p1}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager$1$1;-><init>(Lcom/yanhua/femv2/model/tech/UserLoginManager$1;Lcom/umeng/message/PushAgent;)V

    invoke-virtual {v0, v1}, Lcom/umeng/message/tag/TagManager;->getTags(Lcom/umeng/message/api/UPushTagCallback;)V

    return-void
.end method
