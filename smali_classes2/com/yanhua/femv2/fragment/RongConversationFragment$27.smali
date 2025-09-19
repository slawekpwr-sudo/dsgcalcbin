.class Lcom/yanhua/femv2/fragment/RongConversationFragment$27;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "RongConversationFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->initFragment(Landroid/net/Uri;)V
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
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 1121
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Conversation;)V
    .locals 9

    if-eqz p1, :cond_7

    .line 1123
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$900(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1124
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1125
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "unReadCount"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$102(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I

    goto :goto_0

    .line 1127
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getUnreadMessageCount()I

    move-result v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$102(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I

    .line 1130
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_4

    .line 1131
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v2, :cond_1

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v2}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1132
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v4

    invoke-virtual {v0, v2, v3, v4, v5}, Lio/rong/imlib/RongIMClient;->sendReadReceiptMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;J)V

    .line 1135
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v2, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v2, :cond_4

    .line 1136
    :cond_3
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v3

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getSentTime()J

    move-result-wide v6

    move-object v8, v1

    check-cast v8, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual/range {v3 .. v8}, Lio/rong/imlib/RongIMClient;->syncConversationReadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JLio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 1140
    :cond_4
    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation;->getMentionedCount()I

    move-result p1

    if-lez p1, :cond_5

    .line 1141
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3600(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    goto :goto_1

    .line 1143
    :cond_5
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object v2

    check-cast v1, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {p1, v0, v2, v1}, Lio/rong/imkit/RongIM;->clearMessagesUnreadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 1146
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result p1

    const/16 v0, 0xa

    if-le p1, v0, :cond_7

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 1147
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result p1

    const/16 v0, 0x96

    const v1, 0x7f10035b

    const/4 v2, 0x2

    const-string v3, "%s%s"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-le p1, v0, :cond_6

    .line 1148
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/TextView;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    const-string v2, "150+"

    aput-object v2, v0, v5

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 1150
    :cond_6
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/TextView;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v5

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1153
    :goto_2
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$27$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$27;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1184
    new-instance p1, Landroid/view/animation/TranslateAnimation;

    const/high16 v0, 0x43960000    # 300.0f

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, v1, v1}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 1185
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v1, 0x3e8

    .line 1186
    invoke-virtual {p1, v1, v2}, Landroid/view/animation/TranslateAnimation;->setDuration(J)V

    const-wide/16 v1, 0x7d0

    .line 1187
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 1188
    new-instance v1, Landroid/view/animation/AnimationSet;

    invoke-direct {v1, v4}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 1189
    invoke-virtual {v1, p1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 1190
    invoke-virtual {v1, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 1191
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1192
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_7
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 1121
    check-cast p1, Lio/rong/imlib/model/Conversation;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;->onSuccess(Lio/rong/imlib/model/Conversation;)V

    return-void
.end method
