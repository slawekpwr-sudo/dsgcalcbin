.class Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;
.super Ljava/lang/Object;
.source "PicturePreviewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/image/PicturePreviewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 130
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$000(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$000(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->getChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setChecked(Z)V

    .line 131
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$000(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->getChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$300(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)I

    move-result p1

    if-nez p1, :cond_0

    .line 132
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$400(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$400(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->getChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setChecked(Z)V

    .line 133
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$200(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$500(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$400(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->getChecked()Z

    move-result v0

    iput-boolean v0, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    .line 134
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$3;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$600(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)V

    :cond_0
    return-void
.end method
