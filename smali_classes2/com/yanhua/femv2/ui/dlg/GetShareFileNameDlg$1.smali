.class Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;
.super Ljava/lang/Object;
.source "GetShareFileNameDlg.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZZLandroid/content/DialogInterface$OnClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$isNeedSuffix:Z

.field final synthetic val$isSuffixIgnoreCase:Z

.field final synthetic val$onClickListener:Landroid/content/DialogInterface$OnClickListener;

.field final synthetic val$rootDir:Ljava/lang/String;

.field final synthetic val$suffixList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;Landroid/content/Context;ZLjava/util/List;ZLjava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iput-object p2, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$context:Landroid/content/Context;

    iput-boolean p3, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$isNeedSuffix:Z

    iput-object p4, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$suffixList:Ljava/util/List;

    iput-boolean p5, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$isSuffixIgnoreCase:Z

    iput-object p6, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$rootDir:Ljava/lang/String;

    iput-object p7, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$onClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 43
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->hiddenKeyboard()V

    .line 45
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->inputText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->inputStr:Ljava/lang/String;

    .line 46
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->inputStr:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    .line 47
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$context:Landroid/content/Context;

    const v1, 0x7f100170

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 54
    :cond_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$isNeedSuffix:Z

    if-eqz p1, :cond_1

    .line 55
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->inputStr:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$suffixList:Ljava/util/List;

    iget-boolean v2, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$isSuffixIgnoreCase:Z

    invoke-static {p1, v1, v2}, Lcom/yanhua/femv2/utils/FileUtils;->isValidateSuffix(Ljava/lang/String;Ljava/util/List;Z)Z

    move-result p1

    if-nez p1, :cond_1

    .line 56
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object p1, p1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object v1, v1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f100538

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$suffixList:Ljava/util/List;

    const-string v5, ", "

    .line 57
    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/ToolUtils;->list2String(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    .line 56
    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 61
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$rootDir:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object v1, v1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->inputStr:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/xml/FileUtil;->ExistFile(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 62
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object v0, p1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object v1, v1, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->mContext:Landroid/content/Context;

    const v2, 0x7f10054a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object v2, v2, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->mContext:Landroid/content/Context;

    const v3, 0x7f1001f4

    .line 63
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object v3, v3, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->mContext:Landroid/content/Context;

    const v4, 0x7f10024b

    .line 64
    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    iget-object v4, v4, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->mContext:Landroid/content/Context;

    const v5, 0x7f1005e9

    .line 65
    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1$1;

    invoke-direct {v7, p0}, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1$1;-><init>(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;)V

    new-instance v8, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1$2;

    invoke-direct {v8, p0}, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1$2;-><init>(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;)V

    .line 62
    invoke-static/range {v0 .. v8}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->GetPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->access$002(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 81
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 83
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->val$onClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz p1, :cond_3

    .line 84
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg$1;->this$0:Lcom/yanhua/femv2/ui/dlg/GetShareFileNameDlg;

    invoke-interface {p1, v1, v0}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_3
    :goto_0
    return-void
.end method
