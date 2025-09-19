.class Lcom/yanhua/femv2/fragment/RongConversationFragment$5$1;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment$5;->customLayout(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$5;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$5;)V
    .locals 0

    .line 480
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$5$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 483
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$5$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$5;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$5;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lcom/bigkoo/pickerview/view/OptionsPickerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->returnData()V

    .line 484
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$5$1;->this$1:Lcom/yanhua/femv2/fragment/RongConversationFragment$5;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$5;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$1400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lcom/bigkoo/pickerview/view/OptionsPickerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->dismiss()V

    return-void
.end method
