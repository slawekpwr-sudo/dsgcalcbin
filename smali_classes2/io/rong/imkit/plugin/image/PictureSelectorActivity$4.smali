.class Lio/rong/imkit/plugin/image/PictureSelectorActivity$4;
.super Ljava/lang/Object;
.source "PictureSelectorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$4;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 171
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$4;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$400(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
