.class Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;
.super Ljava/lang/Object;
.source "PictureSelectorActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 204
    iput-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-nez p3, :cond_0

    const-string p1, ""

    goto :goto_0

    .line 211
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$500(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/util/List;

    move-result-object p1

    add-int/lit8 p3, p3, -0x1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 213
    :goto_0
    iget-object p3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p3}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$000(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/16 p4, 0x8

    if-eqz p3, :cond_1

    .line 214
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$400(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 218
    :cond_1
    iget-object p3, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p3, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$002(Lio/rong/imkit/plugin/image/PictureSelectorActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 219
    sget p1, Lio/rong/imkit/R$id;->name:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 220
    iget-object p2, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$600(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;

    move-result-object p2

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$PicTypeBtn;->setText(Ljava/lang/String;)V

    .line 221
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$400(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/view/View;->setVisibility(I)V

    .line 222
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$700(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$CatalogAdapter;->notifyDataSetChanged()V

    .line 223
    iget-object p1, p0, Lio/rong/imkit/plugin/image/PictureSelectorActivity$7;->this$0:Lio/rong/imkit/plugin/image/PictureSelectorActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity;->access$800(Lio/rong/imkit/plugin/image/PictureSelectorActivity;)Landroid/widget/GridView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/image/PictureSelectorActivity$GridViewAdapter;->notifyDataSetChanged()V

    return-void
.end method
