.class Lcom/yanhua/femv2/fragment/RongConversationFragment$30;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->onSelectCustomerServiceGroup(Ljava/util/List;)V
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

    .line 1326
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$30;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1328
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$30;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, p2, v0}, Lio/rong/imlib/RongIMClient;->selectCustomServiceGroup(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
