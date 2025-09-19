.class Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;
.super Ljava/lang/Object;
.source "FileSaveDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 147
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 148
    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 149
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100170

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$600(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 157
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$700(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Ljava/lang/String;

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$700(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 160
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$700(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-string v0, "{"

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 162
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 164
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 p1, p1, -0x2

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 166
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v2}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f1003ed

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v1

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 169
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$300(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 170
    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 169
    invoke-static {p1}, Lcom/yanhua/femv2/xml/FileUtil;->ExistFile(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 171
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f10054a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 172
    invoke-static {v2}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f1001f4

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 173
    invoke-static {v3}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f1000a4

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 174
    invoke-static {v4}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$500(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f100539

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$1;

    invoke-direct {v7, p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$1;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;)V

    new-instance v8, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$2;

    invoke-direct {v8, p0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3$2;-><init>(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;)V

    .line 171
    invoke-static/range {v0 .. v8}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->GetPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$802(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 190
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$800(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_1

    .line 192
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$300(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$3;->this$0:Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;

    .line 193
    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 192
    invoke-static {p1, v0}, Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;->access$900(Lcom/yanhua/femv2/ui/dlg/FileSaveDlg;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
