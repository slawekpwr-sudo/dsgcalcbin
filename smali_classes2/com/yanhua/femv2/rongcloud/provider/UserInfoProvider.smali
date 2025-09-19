.class public Lcom/yanhua/femv2/rongcloud/provider/UserInfoProvider;
.super Ljava/lang/Object;
.source "UserInfoProvider.java"

# interfaces
.implements Lio/rong/imkit/RongIM$UserInfoProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;
    .locals 5

    const/4 v0, 0x0

    .line 28
    :try_start_0
    invoke-static {p1}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getUserBaseInfo(Ljava/lang/String;)Lcom/yanhua/femv2/model/tech/UserInfo;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 32
    :cond_0
    new-instance v2, Lio/rong/imlib/model/UserInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object v3

    .line 33
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v4

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAvatar()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v2, p1, v3, v1}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception p1

    .line 36
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method
