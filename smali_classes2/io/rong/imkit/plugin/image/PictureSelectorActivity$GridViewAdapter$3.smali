.class Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;
.super Ljava/lang/Object;
.source "PictureSelectorActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

.field final synthetic val$holder:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

.field final synthetic val$item:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;)V
    .locals 0

    .line 550
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iput-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$holder:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    iput-object p3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$item:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 553
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$holder:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->checkBox:Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;->getChecked()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1400(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)I

    move-result p1

    const/16 v0, 0x9

    if-ne p1, v0, :cond_0

    .line 554
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$string;->rc_picsel_selected_max:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 558
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$holder:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->checkBox:Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$holder:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->checkBox:Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;->getChecked()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;->setChecked(Z)V

    .line 559
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$item:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$holder:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    iget-object v0, v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->checkBox:Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$SelectBox;->getChecked()Z

    move-result v0

    iput-boolean v0, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    .line 560
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$item:Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;

    iget-boolean p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicItem;->selected:Z

    if-eqz p1, :cond_1

    .line 561
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$holder:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->mask:Landroid/view/View;

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iget-object v0, v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$color;->rc_picsel_grid_mask_pressed:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 563
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->val$holder:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$ViewHolder;->mask:Landroid/view/View;

    iget-object v0, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iget-object v0, v0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-virtual {v0}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$drawable;->rc_sp_grid_mask:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 565
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter$3;->this$1:Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    iget-object p1, p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$1500(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)V

    return-void
.end method
