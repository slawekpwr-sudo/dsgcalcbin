.class Lcom/yanhua/femv2/fragment/RongConversationFragment$23;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->initFragment(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mRealTimeBar:Landroid/view/View;

.field private mRealTimeText:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V
    .locals 0

    .line 971
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorException()V
    .locals 2

    .line 1040
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isDetached()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1041
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeBar:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->hideNotificationView(Landroid/view/View;)V

    .line 1042
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1043
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1044
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3102(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/util/List;)Ljava/util/List;

    :cond_0
    return-void
.end method

.method public onParticipantChanged(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 976
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isDetached()Z

    move-result v0

    if-nez v0, :cond_5

    .line 977
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeBar:Landroid/view/View;

    if-nez v0, :cond_0

    .line 978
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const v1, 0x7f0c0153

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->inflateNotificationView(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeBar:Landroid/view/View;

    .line 979
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeBar:Landroid/view/View;

    const v1, 0x7f0903ca

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeText:Landroid/widget/TextView;

    .line 980
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeBar:Landroid/view/View;

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$23$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$23;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1017
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3102(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/util/List;)Ljava/util/List;

    if-eqz p1, :cond_4

    .line 1019
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 1020
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->hideNotificationView(Landroid/view/View;)V

    goto/16 :goto_1

    .line 1022
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1023
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeText:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1003b7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1024
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1025
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeText:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f10036e

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {v4, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$3200(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1027
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeText:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f10036f

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1030
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->showNotificationView(Landroid/view/View;)V

    goto :goto_1

    .line 1033
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;->mRealTimeBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->hideNotificationView(Landroid/view/View;)V

    :cond_5
    :goto_1
    return-void
.end method
