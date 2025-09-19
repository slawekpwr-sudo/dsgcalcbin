.class Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;
.super Ljava/lang/Object;
.source "HexDevConnTypeFragment.java"

# interfaces
.implements Lcom/yanhua/femv2/support/LocalResManager$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->resetHelpContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

.field final synthetic val$list:Ljava/util/List;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onProgress(I)V
    .locals 0

    return-void
.end method

.method public onResult()V
    .locals 6

    .line 136
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->val$path:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->val$list:Ljava/util/List;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/xml/XmlManager;->readHelpTxt(Ljava/lang/String;Ljava/util/List;)V

    .line 137
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->val$list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 139
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$400(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    const/4 v0, 0x0

    .line 140
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->val$list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 142
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->val$list:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/TipMode;->getDesc()Ljava/lang/String;

    move-result-object v1

    .line 143
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;->this$0:Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;

    invoke-static {v3}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;->access$500(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->getFolderName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 144
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v3

    invoke-static {v2}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;

    invoke-direct {v5, p0, v1, v2, v0}, Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4$1;-><init>(Lcom/yanhua/femv2/fragment/HexDevConnTypeFragment$4;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v3, v4, v5}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 175
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    return-void
.end method
