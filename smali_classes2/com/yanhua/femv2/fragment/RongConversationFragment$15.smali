.class Lcom/yanhua/femv2/fragment/RongConversationFragment$15;
.super Ljava/lang/Object;
.source "RongConversationFragment.java"

# interfaces
.implements Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/RongConversationFragment;->setMoreActionState(Lio/rong/imkit/model/UIMessage;)V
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

    .line 705
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$15;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelectedCountDidExceed()V
    .locals 1

    .line 707
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment$15;->this$0:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->messageSelectedCountDidExceed()V

    return-void
.end method
