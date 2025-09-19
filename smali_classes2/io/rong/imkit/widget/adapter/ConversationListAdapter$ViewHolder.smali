.class public Lio/rong/imkit/widget/adapter/ConversationListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "ConversationListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/adapter/ConversationListAdapter;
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

.field final synthetic this$0:Lio/rong/imkit/widget/adapter/ConversationListAdapter;

.field public unReadMsgCount:Landroid/widget/TextView;

.field public unReadMsgCountIcon:Landroid/widget/ImageView;

.field public unReadMsgCountRight:Landroid/widget/TextView;

.field public unReadMsgCountRightIcon:Landroid/widget/ImageView;


# direct methods
.method protected constructor <init>(Lio/rong/imkit/widget/adapter/ConversationListAdapter;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/ConversationListAdapter$ViewHolder;->this$0:Lio/rong/imkit/widget/adapter/ConversationListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
