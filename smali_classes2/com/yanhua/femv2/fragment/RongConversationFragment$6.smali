.class Lcom/yanhua/femv2/fragment/RongConversationFragment$6;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/OnOptionsSelectListener;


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

    .line 464
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$6;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionsSelect(IIILandroid/view/View;)V
    .locals 0

    .line 468
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p2

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$6;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p2

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$6;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    .line 469
    invoke-static {p3, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1602(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I

    move-result p3

    const-string p4, "trans_send_last_des_index_key"

    .line 468
    invoke-virtual {p2, p4, p3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    .line 470
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$6;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)[Ljava/lang/String;

    move-result-object p2

    aget-object p1, p2, p1

    .line 471
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$6;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1800(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/TextView;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 472
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$6;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1800(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
