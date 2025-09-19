.class Lcom/yanhua/femv2/fragment/RongConversationFragment$5;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/CustomListener;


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

    .line 475
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$5;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public customLayout(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f0904c9

    .line 478
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f090208

    .line 479
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 480
    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$5$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$5$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$5;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 488
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$5$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$5$2;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment$5;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
