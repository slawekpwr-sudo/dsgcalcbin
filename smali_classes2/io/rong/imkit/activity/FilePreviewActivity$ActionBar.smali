.class public Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;
.super Ljava/lang/Object;
.source "FilePreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/activity/FilePreviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ActionBar"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/activity/FilePreviewActivity;


# direct methods
.method public constructor <init>(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 548
    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setActionBar(I)Landroid/view/View;
    .locals 2

    .line 550
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/activity/FilePreviewActivity;->access$500(Lio/rong/imkit/activity/FilePreviewActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 551
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/activity/FilePreviewActivity;->access$600(Lio/rong/imkit/activity/FilePreviewActivity;)Landroid/view/ViewGroup;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 552
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/activity/FilePreviewActivity$ActionBar;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {v1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$700(Lio/rong/imkit/activity/FilePreviewActivity;)Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
