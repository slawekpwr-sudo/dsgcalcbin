.class Lio/rong/imkit/fragment/ConversationFragment$15;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "ConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment;->initFragment(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Lio/rong/imlib/model/Conversation;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;)V
    .locals 0

    .line 762
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Conversation;)V
    .locals 8

    if-eqz p1, :cond_7

    .line 765
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1800(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 766
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1900(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 767
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1900(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "unReadCount"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$102(Lio/rong/imkit/fragment/ConversationFragment;I)I

    goto :goto_0

    .line 769
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getUnreadMessageCount()I

    move-result v1

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$102(Lio/rong/imkit/fragment/ConversationFragment;I)I

    .line 771
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result v0

    if-lez v0, :cond_4

    .line 772
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2000(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    .line 773
    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v1, :cond_1

    .line 774
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 775
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationFragment;->access$600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lio/rong/imlib/RongIMClient;->sendReadReceiptMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;J)V

    .line 778
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2100(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$2000(Lio/rong/imkit/fragment/ConversationFragment;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v1, :cond_3

    :cond_2
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    .line 779
    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    .line 780
    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v1, :cond_4

    .line 781
    :cond_3
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v5

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lio/rong/imlib/RongIMClient;->syncConversationReadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JLio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 784
    :cond_4
    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getMentionedCount()I

    move-result p1

    if-lez p1, :cond_5

    .line 785
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2200(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    goto :goto_1

    .line 787
    :cond_5
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/RongIM;->clearMessagesUnreadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 790
    :goto_1
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result p1

    const/16 v0, 0xa

    if-le p1, v0, :cond_7

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 791
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result p1

    const/16 v0, 0x96

    const/4 v1, 0x2

    const-string v2, "%s%s"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le p1, v0, :cond_6

    .line 792
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2300(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/TextView;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "150+"

    aput-object v1, v0, v4

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v1}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v5, Lio/rong/imkit/R$string;->rc_new_messages:I

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 794
    :cond_6
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$2300(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/TextView;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$100(Lio/rong/imkit/fragment/ConversationFragment;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v1}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v5, Lio/rong/imkit/R$string;->rc_new_messages:I

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 796
    :goto_2
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$15$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/ConversationFragment$15$1;-><init>(Lio/rong/imkit/fragment/ConversationFragment$15;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 832
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/high16 v0, 0x43960000    # 300.0f

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, v1, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 833
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v1, 0x3e8

    .line 834
    invoke-virtual {p1, v1, v2}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const-wide/16 v1, 0x7d0

    .line 835
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 836
    new-instance v1, Landroid/view/animation/AnimationSet;

    invoke-direct {v1, v3}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 837
    invoke-virtual {v1, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 838
    invoke-virtual {v1, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 839
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 840
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$15;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_7
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 762
    check-cast p1, Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment$15;->onSuccess(Lio/rong/imlib/model/Conversation;)V

    return-void
.end method
