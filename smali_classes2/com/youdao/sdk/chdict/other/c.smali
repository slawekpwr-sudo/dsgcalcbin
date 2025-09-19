.class final Lcom/youdao/sdk/chdict/other/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/youdao/sdk/chdict/DictListener;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/youdao/sdk/chdict/DictListener;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/youdao/sdk/chdict/other/c;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/youdao/sdk/chdict/other/c;->b:Lcom/youdao/sdk/chdict/DictListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 48
    iget-object v0, p0, Lcom/youdao/sdk/chdict/other/c;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/youdao/sdk/chdict/other/a;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 50
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    const-string v1, "failed"

    goto :goto_0

    :cond_0
    const-string v1, "successed"

    .line 51
    :goto_0
    iget-object v2, p0, Lcom/youdao/sdk/chdict/other/c;->a:Ljava/lang/String;

    sget-object v3, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    sget-object v4, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    const-string v5, "querysdk_chdictquery"

    invoke-static {v5, v2, v1, v3, v4}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    .line 52
    iget-object v1, p0, Lcom/youdao/sdk/chdict/other/c;->b:Lcom/youdao/sdk/chdict/DictListener;

    invoke-interface {v1, v0}, Lcom/youdao/sdk/chdict/DictListener;->onResult(Ljava/util/List;)V

    return-void
.end method
