.class Lio/rong/imkit/fragment/ConversationFragment$11;
.super Ljava/lang/Object;
.source "ConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationFragment;->initFragment(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mRealTimeBar:Landroid/view/View;

.field private mRealTimeText:Landroid/widget/TextView;

.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationFragment;)V
    .locals 0

    .line 605
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorException()V
    .locals 2

    .line 673
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v0}, Lio/rong/imkit/fragment/ConversationFragment;->isDetached()Z

    move-result v0

    if-nez v0, :cond_0

    .line 674
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeBar:Landroid/view/View;

    invoke-virtual {v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->hideNotificationView(Landroid/view/View;)V

    .line 675
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 676
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0}, Lio/rong/imkit/fragment/ConversationFragment;->access$1600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 677
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->access$1602(Lio/rong/imkit/fragment/ConversationFragment;Ljava/util/List;)Ljava/util/List;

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

    .line 612
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v0}, Lio/rong/imkit/fragment/ConversationFragment;->isDetached()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 615
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeBar:Landroid/view/View;

    if-nez v0, :cond_1

    .line 616
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    sget v1, Lio/rong/imkit/R$layout;->rc_notification_realtime_location:I

    invoke-virtual {v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->inflateNotificationView(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeBar:Landroid/view/View;

    .line 617
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeBar:Landroid/view/View;

    sget v1, Lio/rong/imkit/R$id;->real_time_location_text:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeText:Landroid/widget/TextView;

    .line 618
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeBar:Landroid/view/View;

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$11$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/fragment/ConversationFragment$11$1;-><init>(Lio/rong/imkit/fragment/ConversationFragment$11;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 652
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-static {v0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$1602(Lio/rong/imkit/fragment/ConversationFragment;Ljava/util/List;)Ljava/util/List;

    if-eqz p1, :cond_5

    .line 654
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_2

    .line 655
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->hideNotificationView(Landroid/view/View;)V

    goto/16 :goto_1

    .line 657
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 658
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeText:Landroid/widget/TextView;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v0}, Lio/rong/imkit/fragment/ConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_you_are_sharing_location:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 659
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4

    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 660
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeText:Landroid/widget/TextView;

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v3}, Lio/rong/imkit/fragment/ConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lio/rong/imkit/R$string;->rc_other_is_sharing_location:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {v4, p1}, Lio/rong/imkit/fragment/ConversationFragment;->access$1700(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 662
    :cond_4
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeText:Landroid/widget/TextView;

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    invoke-virtual {v3}, Lio/rong/imkit/fragment/ConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lio/rong/imkit/R$string;->rc_others_are_sharing_location:I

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

    .line 664
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->showNotificationView(Landroid/view/View;)V

    goto :goto_1

    .line 667
    :cond_5
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->this$0:Lio/rong/imkit/fragment/ConversationFragment;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment$11;->mRealTimeBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Lio/rong/imkit/fragment/ConversationFragment;->hideNotificationView(Landroid/view/View;)V

    :goto_1
    return-void
.end method
