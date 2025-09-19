.class public Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "RongConversationListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/adapter/RongConversationListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ViewHolder"
.end annotation


# instance fields
.field public contentView:Lio/rong/imkit/widget/ProviderContainerView;

.field public layout:Landroid/view/View;

.field public leftImageLayout:Landroid/view/View;

.field public leftImageView:Lio/rong/imkit/widget/AsyncImageView;

.field public leftUnReadView:Landroid/view/View;

.field public rightImageLayout:Landroid/view/View;

.field public rightImageView:Lio/rong/imkit/widget/AsyncImageView;

.field public rightUnReadView:Landroid/view/View;

.field final synthetic this$0:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

.field public unReadMsgCount:Landroid/widget/TextView;

.field public unReadMsgCountIcon:Landroid/widget/ImageView;

.field public unReadMsgCountRight:Landroid/widget/TextView;

.field public unReadMsgCountRightIcon:Landroid/widget/ImageView;


# direct methods
.method protected constructor <init>(Lcom/yanhua/femv2/adapter/RongConversationListAdapter;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lcom/yanhua/femv2/adapter/RongConversationListAdapter$ViewHolder;->this$0:Lcom/yanhua/femv2/adapter/RongConversationListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
