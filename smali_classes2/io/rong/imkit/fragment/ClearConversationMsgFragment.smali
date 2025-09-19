.class public Lio/rong/imkit/fragment/ClearConversationMsgFragment;
.super Lio/rong/imkit/fragment/BaseSettingFragment;
.source "ClearConversationMsgFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/AlterDialogFragment$AlterDialogBtnListener;


# instance fields
.field private conversation:Lio/rong/imlib/model/Conversation;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lio/rong/imkit/fragment/BaseSettingFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected initData()V
    .locals 0

    return-void
.end method

.method public onDialogNegativeClick(Lio/rong/imkit/widget/AlterDialogFragment;)V
    .locals 0

    .line 56
    invoke-virtual {p1}, Lio/rong/imkit/widget/AlterDialogFragment;->dismiss()V

    return-void
.end method

.method public onDialogPositiveClick(Lio/rong/imkit/widget/AlterDialogFragment;)V
    .locals 3

    .line 61
    iget-object p1, p0, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->conversation:Lio/rong/imlib/model/Conversation;

    if-nez p1, :cond_0

    return-void

    .line 64
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->conversation:Lio/rong/imlib/model/Conversation;

    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->conversation:Lio/rong/imlib/model/Conversation;

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation;->getTargetId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lio/rong/imkit/fragment/ClearConversationMsgFragment$1;

    invoke-direct {v2, p0}, Lio/rong/imkit/fragment/ClearConversationMsgFragment$1;-><init>(Lio/rong/imkit/fragment/ClearConversationMsgFragment;)V

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->clearMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 76
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->conversation:Lio/rong/imlib/model/Conversation;

    invoke-virtual {v0}, Lio/rong/imlib/model/Conversation;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->conversation:Lio/rong/imlib/model/Conversation;

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation;->getTargetId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->clearTextMessageDraft(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method protected onSettingItemClick(Landroid/view/View;)V
    .locals 3

    .line 43
    new-instance p1, Lio/rong/imlib/model/Conversation;

    invoke-direct {p1}, Lio/rong/imlib/model/Conversation;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->conversation:Lio/rong/imlib/model/Conversation;

    .line 44
    iget-object p1, p0, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->conversation:Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Conversation;->setConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)V

    .line 45
    iget-object p1, p0, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->conversation:Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->getTargetId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Conversation;->setTargetId(Ljava/lang/String;)V

    .line 47
    sget p1, Lio/rong/imkit/R$string;->rc_setting_name:I

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$string;->rc_setting_clear_msg_prompt:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_dialog_cancel:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$string;->rc_dialog_ok:I

    invoke-virtual {p0, v2}, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lio/rong/imkit/widget/AlterDialogFragment;->newInstance(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/widget/AlterDialogFragment;

    move-result-object p1

    .line 48
    invoke-virtual {p1, p0}, Lio/rong/imkit/widget/AlterDialogFragment;->setOnAlterDialogBtnListener(Lio/rong/imkit/widget/AlterDialogFragment$AlterDialogBtnListener;)V

    .line 49
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AlterDialogFragment;->show(Landroid/support/v4/app/FragmentManager;)V

    return-void
.end method

.method protected setSwitchBtnVisibility()I
    .locals 1

    const/16 v0, 0x8

    return v0
.end method

.method protected setSwitchButtonEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected setTitle()Ljava/lang/String;
    .locals 1

    .line 28
    sget v0, Lio/rong/imkit/R$string;->rc_setting_clear_msg_name:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/fragment/ClearConversationMsgFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected toggleSwitch(Z)V
    .locals 0

    return-void
.end method
