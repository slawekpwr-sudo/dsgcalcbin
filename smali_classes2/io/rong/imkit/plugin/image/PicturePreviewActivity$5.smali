.class Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;
.super Ljava/lang/Object;
.source "PicturePreviewActivity.java"

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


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

    .line 157
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 4

    .line 164
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v0, p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$502(Lio/rong/imkit/plugin/image/PicturePreviewActivity;I)I

    .line 165
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$800(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    add-int/lit8 v2, p1, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v2}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$200(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const-string v2, "%d/%d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    iget-object v0, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$400(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/image/PicturePreviewActivity$5;->this$0:Lio/rong/imkit/plugin/image/PicturePreviewActivity;

    invoke-static {v1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity;->access$200(Lio/rong/imkit/plugin/image/PicturePreviewActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-boolean p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    invoke-virtual {v0, p1}, Lio/rong/imkit/plugin/image/PicturePreviewActivity$CheckButton;->setChecked(Z)V

    return-void
.end method
