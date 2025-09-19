.class Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;
.super Ljava/lang/Object;
.source "RongConversationListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/fragment/RongConversationListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConversationConfig"
.end annotation


# instance fields
.field conversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field isGathered:Z

.field final synthetic this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;


# direct methods
.method private constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)V
    .locals 0

    .line 1710
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;->this$0:Lcom/yanhua/femv2/fragment/RongConversationListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;Lcom/yanhua/femv2/fragment/RongConversationListFragment$1;)V
    .locals 0

    .line 1706
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationListFragment$ConversationConfig;-><init>(Lcom/yanhua/femv2/fragment/RongConversationListFragment;)V

    return-void
.end method
