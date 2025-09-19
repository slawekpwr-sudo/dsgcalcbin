.class Lio/rong/imkit/fragment/SetConversationNotificationFragment$2;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "SetConversationNotificationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/SetConversationNotificationFragment;->toggleSwitch(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/SetConversationNotificationFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/SetConversationNotificationFragment;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lio/rong/imkit/fragment/SetConversationNotificationFragment$2;->this$0:Lio/rong/imkit/fragment/SetConversationNotificationFragment;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 98
    iget-object p1, p0, Lio/rong/imkit/fragment/SetConversationNotificationFragment$2;->this$0:Lio/rong/imkit/fragment/SetConversationNotificationFragment;

    invoke-virtual {p1}, Lio/rong/imkit/fragment/SetConversationNotificationFragment;->getSwitchBtnStatus()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lio/rong/imkit/fragment/SetConversationNotificationFragment;->setSwitchBtnStatus(Z)V

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;)V
    .locals 1

    const-string p1, "SetConversationNotificationFragment"

    const-string v0, "SetConversationNotificationFragment onSuccess--"

    .line 93
    invoke-static {p1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 89
    check-cast p1, Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/SetConversationNotificationFragment$2;->onSuccess(Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;)V

    return-void
.end method
