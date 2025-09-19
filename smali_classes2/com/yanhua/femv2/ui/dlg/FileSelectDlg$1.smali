.class Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;
.super Ljava/lang/Object;
.source "FileSelectDlg.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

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

    .line 118
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$002(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;Z)Z

    .line 121
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 122
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$202(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;Ljava/io/File;)Ljava/io/File;

    .line 123
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$300(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)V

    goto/16 :goto_1

    .line 125
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$400(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 126
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const p2, 0x7f100180

    .line 128
    :try_start_0
    new-instance p4, Ljava/io/File;

    invoke-direct {p4, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p4

    .line 130
    invoke-virtual {p4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    .line 131
    iget-object p5, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p5}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Landroid/content/Context;

    move-result-object p5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p5, p4}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 134
    :goto_0
    :try_start_1
    new-instance p4, Ljava/io/File;

    invoke-direct {p4, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 135
    invoke-virtual {p4}, Ljava/io/File;->length()J

    move-result-wide p4

    const-wide/16 v0, 0x1

    cmp-long p1, p4, v0

    if-gez p1, :cond_1

    .line 137
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Landroid/content/Context;

    move-result-object p1

    iget-object p3, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p3}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 141
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$400(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;

    move-result-object p1

    iget-object p4, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p4}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;->usrSelectedPath(Ljava/lang/String;)V

    .line 142
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->dismiss()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 145
    iget-object p3, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p3}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Landroid/content/Context;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p5, p0, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;

    invoke-static {p5}, Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSelectDlg;)Landroid/content/Context;

    move-result-object p5

    invoke-virtual {p5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    invoke-virtual {p5, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 146
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :cond_2
    :goto_1
    return-void
.end method
