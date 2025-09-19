.class Lcom/yanhua/femv2/device/business/FlowBusiness$20;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness;->loadFile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

.field final synthetic val$cfilepath:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/widget/TextView;)V
    .locals 0

    .line 2968
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->val$cfilepath:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 2971
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 2972
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->val$cfilepath:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2973
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 2974
    new-instance p3, Ljava/io/File;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2975
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 2976
    invoke-virtual {p3}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 2977
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->val$cfilepath:Landroid/widget/TextView;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2978
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 2979
    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/FileManageUtil;->lists(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    const/4 p3, 0x0

    .line 2980
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p4

    if-ge p3, p4, :cond_2

    .line 2981
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/io/File;

    .line 2982
    sget-object p5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FileName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2983
    invoke-virtual {p4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p5

    const-string v0, ".bin"

    .line 2984
    invoke-virtual {p5, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_0

    invoke-virtual {p4}, Ljava/io/File;->isDirectory()Z

    move-result p5

    if-eqz p5, :cond_1

    .line 2985
    :cond_0
    invoke-interface {p1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 2988
    :cond_2
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    move-result-object p2

    if-nez p2, :cond_3

    .line 2989
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    new-instance p3, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    iget-object p4, p2, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-direct {p3, p4}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;-><init>(Landroid/content/Context;)V

    invoke-static {p2, p3}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1902(Lcom/yanhua/femv2/device/business/FlowBusiness;Lcom/yanhua/femv2/adapter/LoadingFileAdapter;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    .line 2991
    :cond_3
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->setData(Ljava/util/List;)V

    .line 2992
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-static {p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$1900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->notifyDataSetChanged()V

    return-void

    .line 2997
    :cond_4
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$20;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object p5, p5, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100104

    invoke-virtual {p5, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p3}, Lcom/yanhua/femv2/device/business/FlowBusiness;->access$2000(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;Ljava/io/File;)V

    :cond_5
    return-void
.end method
