.class Lcom/yanhua/femv2/common/AppContext$1$1;
.super Ljava/lang/Object;
.source "AppContext.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/common/AppContext$1;->getGroupMembers(Ljava/lang/String;Lio/rong/imkit/RongIM$IGroupMemberCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/common/AppContext$1;

.field final synthetic val$callback:Lio/rong/imkit/RongIM$IGroupMemberCallback;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/common/AppContext$1;Lio/rong/imkit/RongIM$IGroupMemberCallback;)V
    .locals 0

    .line 423
    iput-object p1, p0, Lcom/yanhua/femv2/common/AppContext$1$1;->this$1:Lcom/yanhua/femv2/common/AppContext$1;

    iput-object p2, p0, Lcom/yanhua/femv2/common/AppContext$1$1;->val$callback:Lio/rong/imkit/RongIM$IGroupMemberCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;Z)V
    .locals 7

    if-eqz p1, :cond_2

    .line 427
    check-cast p1, Ljava/util/Map;

    .line 429
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 430
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 431
    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 432
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 433
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 434
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 435
    new-instance v3, Lio/rong/imlib/model/UserInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getUserId()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 436
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getNickName()Ljava/lang/String;

    move-result-object v5

    .line 437
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v6

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserInfo;->getAvatar()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getAvatarUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 436
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v3, v4, v5, v2}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 435
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 440
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/common/AppContext$1$1;->val$callback:Lio/rong/imkit/RongIM$IGroupMemberCallback;

    invoke-interface {p1, v0}, Lio/rong/imkit/RongIM$IGroupMemberCallback;->onGetGroupMembersResult(Ljava/util/List;)V

    :cond_2
    return-void
.end method
