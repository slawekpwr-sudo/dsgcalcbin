.class Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;
.super Ljava/lang/Object;
.source "RongUserInfoManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;)Lio/rong/imlib/model/PublicServiceProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/userInfoCache/RongUserInfoManager;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$type:Lio/rong/imlib/model/Conversation$PublicServiceType;


# direct methods
.method constructor <init>(Lio/rong/imkit/userInfoCache/RongUserInfoManager;Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 502
    iput-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->this$0:Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    iput-object p2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->val$type:Lio/rong/imlib/model/Conversation$PublicServiceType;

    iput-object p3, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->val$id:Ljava/lang/String;

    iput-object p4, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 505
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 506
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getPublicServiceProfileProvider()Lio/rong/imkit/RongIM$PublicServiceProfileProvider;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 507
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getPublicServiceProfileProvider()Lio/rong/imkit/RongIM$PublicServiceProfileProvider;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->val$type:Lio/rong/imlib/model/Conversation$PublicServiceType;

    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->val$id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lio/rong/imkit/RongIM$PublicServiceProfileProvider;->getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;)Lio/rong/imlib/model/PublicServiceProfile;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 509
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->this$0:Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    invoke-static {v1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->access$400(Lio/rong/imkit/userInfoCache/RongUserInfoManager;)Lio/rong/imkit/cache/RongCache;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->val$key:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->this$0:Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    invoke-static {v1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->access$300(Lio/rong/imkit/userInfoCache/RongUserInfoManager;)Lio/rong/imkit/userInfoCache/IRongCacheListener;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 511
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->this$0:Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    invoke-static {v1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->access$300(Lio/rong/imkit/userInfoCache/RongUserInfoManager;)Lio/rong/imkit/userInfoCache/IRongCacheListener;

    move-result-object v1

    invoke-interface {v1, v0}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onPublicServiceProfileUpdated(Lio/rong/imlib/model/PublicServiceProfile;)V

    goto :goto_0

    .line 516
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->val$type:Lio/rong/imlib/model/Conversation$PublicServiceType;

    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;->val$id:Ljava/lang/String;

    new-instance v3, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2$1;

    invoke-direct {v3, p0}, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2$1;-><init>(Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;)V

    invoke-virtual {v0, v1, v2, v3}, Lio/rong/imkit/RongIM;->getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_1
    :goto_0
    return-void
.end method
