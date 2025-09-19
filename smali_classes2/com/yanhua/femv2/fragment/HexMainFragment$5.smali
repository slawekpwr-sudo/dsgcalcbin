.class Lcom/yanhua/femv2/fragment/HexMainFragment$5;
.super Ljava/lang/Object;
.source "HexMainFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexMainFragment;->exeFillFun(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexMainFragment;)V
    .locals 0

    .line 778
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 8

    .line 781
    check-cast p1, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;

    .line 782
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->getFirstInputValue()Ljava/lang/String;

    move-result-object v0

    .line 783
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->getSecondInputValue()Ljava/lang/String;

    move-result-object v1

    .line 784
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 785
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    iput-object v0, v2, Lcom/yanhua/femv2/fragment/HexMainFragment;->firstAddressStr:Ljava/lang/String;

    .line 786
    :cond_0
    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 787
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    iput-object v1, v2, Lcom/yanhua/femv2/fragment/HexMainFragment;->secondAddressStr:Ljava/lang/String;

    :cond_1
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v3, p2, :cond_8

    .line 789
    sget-object p2, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    aput-object v1, v5, v3

    const-string v7, "%s-%s"

    invoke-static {v7, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p2, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/Utility;->bs2int([B)I

    move-result p2

    .line 791
    invoke-static {v1}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/Utility;->bs2int([B)I

    move-result v0

    .line 792
    sget-object v1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v5, v3

    const-string v7, "%d-%d"

    invoke-static {v7, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 793
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    mul-int/lit8 p2, p2, 0x2

    invoke-static {v1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$302(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I

    .line 794
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    mul-int/lit8 v0, v0, 0x2

    invoke-static {p2, v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$402(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I

    .line 796
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->getFillingType()I

    move-result p2

    .line 797
    sget-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v6

    const-string v5, "fillType: %d"

    invoke-static {v5, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_5

    if-eq p2, v3, :cond_2

    goto :goto_0

    .line 809
    :cond_2
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->getFilePath()Ljava/lang/String;

    move-result-object p1

    .line 810
    sget-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-array v1, v3, [Ljava/lang/Object;

    aput-object p1, v1, v6

    const-string v5, "filePath: %s"

    invoke-static {v5, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 812
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 813
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_3

    .line 815
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const v1, 0x7f100172

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    goto :goto_1

    .line 817
    :cond_3
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v2

    if-nez v2, :cond_4

    goto :goto_0

    .line 820
    :cond_4
    array-length p1, v2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$400(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$300(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result v1

    sub-int/2addr v0, v1

    div-int/2addr v0, v4

    add-int/2addr v0, v3

    if-eq p1, v0, :cond_6

    .line 822
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const v1, 0x7f10010e

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 803
    :cond_5
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/HexFillDlg;->getFillData()Ljava/lang/String;

    move-result-object p1

    .line 804
    sget-object v0, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-array v1, v3, [Ljava/lang/Object;

    aput-object p1, v1, v6

    const-string v2, "data: %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 805
    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 806
    sget-object p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->TAG:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {v2}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v6

    const-string v1, "hexBytes: %s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    const/4 p1, 0x1

    :goto_1
    if-eqz p1, :cond_a

    .line 831
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$600(Lcom/yanhua/femv2/fragment/HexMainFragment;)Lcom/yanhua/femv2/adapter/HexAdapter;

    move-result-object p1

    if-nez p2, :cond_7

    goto :goto_2

    :cond_7
    const/4 v3, 0x0

    :goto_2
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    .line 832
    invoke-static {p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$300(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result p2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$400(Lcom/yanhua/femv2/fragment/HexMainFragment;)I

    move-result v0

    .line 831
    invoke-virtual {p1, v2, v3, p2, v0}, Lcom/yanhua/femv2/adapter/HexAdapter;->replaceData([BZII)V

    .line 833
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const/4 p2, 0x6

    invoke-static {p1, p2, v6}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$900(Lcom/yanhua/femv2/fragment/HexMainFragment;IZ)V

    goto :goto_3

    :cond_8
    if-nez p2, :cond_9

    .line 837
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    iput-object v2, p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->firstAddressStr:Ljava/lang/String;

    .line 838
    iput-object v2, p1, Lcom/yanhua/femv2/fragment/HexMainFragment;->secondAddressStr:Ljava/lang/String;

    goto :goto_3

    .line 841
    :cond_9
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const/4 p2, 0x7

    invoke-static {p1, p2}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$1002(Lcom/yanhua/femv2/fragment/HexMainFragment;I)I

    .line 842
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/HexMainFragment$5;->this$0:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->access$1100(Lcom/yanhua/femv2/fragment/HexMainFragment;)V

    :cond_a
    :goto_3
    return-void
.end method
