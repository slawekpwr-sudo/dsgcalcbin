.class Lcom/yanhua/femv2/fragment/RongConversationFragment$28;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Lio/rong/imlib/model/PublicServiceProfile;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 1211
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$28;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/PublicServiceProfile;)V
    .locals 1

    .line 1213
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$28;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->updatePublicServiceMenu(Lio/rong/imlib/model/PublicServiceProfile;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1211
    check-cast p1, Lio/rong/imlib/model/PublicServiceProfile;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$28;->onSuccess(Lio/rong/imlib/model/PublicServiceProfile;)V

    return-void
.end method
