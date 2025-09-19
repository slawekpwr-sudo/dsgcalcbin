.class Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$2;
.super Ljava/lang/Object;
.source "FriendInfoActivity.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;)V
    .locals 0

    .line 232
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendInfoActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/FriendInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 2

    if-nez p2, :cond_1

    .line 236
    invoke-virtual {p1}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result p2

    const/4 v0, 0x0

    .line 237
    invoke-virtual {p1, v0}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 239
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    const/16 v1, -0x1e

    if-ge v0, v1, :cond_0

    add-int/lit8 p2, p2, 0x4

    .line 244
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/AbsListView;->setSelection(I)V

    :cond_1
    return-void
.end method
