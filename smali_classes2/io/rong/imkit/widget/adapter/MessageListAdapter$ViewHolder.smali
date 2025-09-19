.class public Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "MessageListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/widget/adapter/MessageListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "ViewHolder"
.end annotation


# instance fields
.field public contentView:Lio/rong/imkit/widget/ProviderContainerView;

.field public layout:Landroid/view/ViewGroup;

.field public layoutItem:Landroid/widget/RelativeLayout;

.field public leftIconView:Lio/rong/imkit/widget/AsyncImageView;

.field public message_check:Landroid/widget/CheckBox;

.field public nameView:Landroid/widget/TextView;

.field public progressBar:Landroid/widget/ProgressBar;

.field public readReceipt:Landroid/widget/TextView;

.field public readReceiptRequest:Landroid/widget/TextView;

.field public readReceiptStatus:Landroid/widget/TextView;

.field public rightIconView:Lio/rong/imkit/widget/AsyncImageView;

.field public sentStatus:Landroid/widget/TextView;

.field final synthetic this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

.field public time:Landroid/widget/TextView;

.field public warning:Landroid/widget/ImageView;


# direct methods
.method protected constructor <init>(Lio/rong/imkit/widget/adapter/MessageListAdapter;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lio/rong/imkit/widget/adapter/MessageListAdapter$ViewHolder;->this$0:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
