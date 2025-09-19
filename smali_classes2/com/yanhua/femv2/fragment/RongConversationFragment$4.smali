.class Lcom/yanhua/femv2/fragment/RongConversationFragment$4;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    const-string p1, "RCFragment"

    const-string v0, "Trans and send has been clicked."

    .line 407
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 408
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)[Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1600(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v0

    aget-object p1, p1, v0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    .line 409
    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1600(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v1

    aget-object v0, v0, v1

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 408
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 410
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v0

    .line 411
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    .line 412
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imkit/mention/RongMentionManager;->onSendButtonClick()Lio/rong/imlib/model/MentionedInfo;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 417
    invoke-virtual {v4}, Lio/rong/imlib/model/MentionedInfo;->getMentionedUserIdList()Ljava/util/List;

    move-result-object v4

    move-object v5, v0

    const/4 v0, 0x0

    .line 418
    :goto_0
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v0, v6, :cond_1

    .line 419
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v6

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    .line 431
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v6

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    if-nez v6, :cond_0

    goto :goto_1

    .line 434
    :cond_0
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object v7

    invoke-virtual {v7, v6}, Lio/rong/imkit/mention/RongMentionManager;->mentionMember(Lio/rong/imlib/model/UserInfo;)V

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    .line 435
    invoke-virtual {v6}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v7, v1

    const-string v6, "@%s "

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 436
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 437
    invoke-virtual {v5, v6, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move-object v0, v5

    .line 442
    :cond_2
    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/TranslateLanguage;->translate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 445
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/InputDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f100562

    invoke-virtual {v2, v3}, Landroid/support/v4/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/fragment/RongConversationFragment$4$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$4$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$4;)V

    invoke-direct {v0, v1, v2, p1, v3}, Lcom/yanhua/femv2/ui/dlg/InputDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    const/4 p1, 0x5

    .line 458
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->setMaxLines(I)V

    .line 459
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const v1, 0x7f10040c

    invoke-virtual {p1, v1}, Landroid/support/v4/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->setAckBtnText(Ljava/lang/String;)V

    .line 460
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->show()V

    return-void
.end method
