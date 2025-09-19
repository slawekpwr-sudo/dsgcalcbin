.class Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;
.super Landroid/widget/BaseAdapter;
.source "FileSaveDlg.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    if-nez p2, :cond_0

    .line 310
    new-instance p2, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V

    .line 311
    iget-object p3, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p3}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c00d8

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f090242

    .line 312
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;->imageView:Landroid/widget/ImageView;

    const v0, 0x7f090159

    .line 313
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;->textView:Landroid/widget/TextView;

    .line 314
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 316
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;

    move-object v2, p3

    move-object p3, p2

    move-object p2, v2

    .line 318
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 319
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 320
    iget-object v0, p2, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;->imageView:Landroid/widget/ImageView;

    const v1, 0x7f0e0026

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 322
    :cond_1
    iget-object v0, p2, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;->imageView:Landroid/widget/ImageView;

    const v1, 0x7f0e005c

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 324
    :goto_1
    iget-object p2, p2, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$HolderView;->textView:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p3
.end method
