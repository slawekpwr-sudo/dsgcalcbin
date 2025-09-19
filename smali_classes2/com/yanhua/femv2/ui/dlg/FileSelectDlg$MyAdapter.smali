.class Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;
.super Landroid/widget/BaseAdapter;
.source "FileSelectDlg.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V
    .locals 0

    .line 228
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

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

    .line 237
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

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

    .line 249
    new-instance p2, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;

    iget-object p3, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-direct {p2, p3}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V

    .line 250
    iget-object p3, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p3}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0c00d8

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f090242

    .line 251
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;->imageView:Landroid/widget/ImageView;

    const v0, 0x7f090159

    .line 252
    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;->textView:Landroid/widget/TextView;

    .line 253
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 255
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;

    move-object v2, p3

    move-object p3, p2

    move-object p2, v2

    .line 257
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 258
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 259
    iget-object v0, p2, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;->imageView:Landroid/widget/ImageView;

    const v1, 0x7f0e0026

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 261
    :cond_1
    iget-object v0, p2, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;->imageView:Landroid/widget/ImageView;

    const v1, 0x7f0e005c

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 263
    :goto_1
    iget-object p2, p2, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$HolderView;->textView:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p3
.end method
