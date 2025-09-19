.class Lcom/yanhua/femv2/support/TranslateLanguage$1;
.super Ljava/lang/Object;
.source "TranslateLanguage.java"

# interfaces
.implements Lcom/youdao/sdk/ydtranslate/TranslateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/TranslateLanguage;->translate_p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x0

    .line 90
    sput-object p1, Lcom/yanhua/femv2/support/TranslateLanguage;->TransResult:Lcom/youdao/sdk/ydtranslate/Translate;

    .line 91
    sput-object p2, Lcom/yanhua/femv2/support/TranslateLanguage;->ErrorMsg:Ljava/lang/String;

    .line 92
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$000()[B

    move-result-object p1

    monitor-enter p1

    const/4 p2, 0x1

    .line 93
    :try_start_0
    invoke-static {p2}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$102(Z)Z

    .line 94
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$000()[B

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 95
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public onResult(Lcom/youdao/sdk/ydtranslate/Translate;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 100
    sput-object p1, Lcom/yanhua/femv2/support/TranslateLanguage;->TransResult:Lcom/youdao/sdk/ydtranslate/Translate;

    .line 101
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$000()[B

    move-result-object p1

    monitor-enter p1

    const/4 p2, 0x1

    .line 102
    :try_start_0
    invoke-static {p2}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$102(Z)Z

    .line 103
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$000()[B

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 104
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public onResult(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/ydtranslate/Translate;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 111
    sput-object p4, Lcom/yanhua/femv2/support/TranslateLanguage;->ErrorMsg:Ljava/lang/String;

    const/4 p2, 0x0

    .line 113
    :try_start_0
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/youdao/sdk/ydtranslate/Translate;

    sput-object p1, Lcom/yanhua/femv2/support/TranslateLanguage;->TransResult:Lcom/youdao/sdk/ydtranslate/Translate;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 115
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    .line 116
    sput-object p1, Lcom/yanhua/femv2/support/TranslateLanguage;->TransResult:Lcom/youdao/sdk/ydtranslate/Translate;

    .line 118
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$000()[B

    move-result-object p1

    monitor-enter p1

    const/4 p2, 0x1

    .line 119
    :try_start_1
    invoke-static {p2}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$102(Z)Z

    .line 120
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->access$000()[B

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->notify()V

    .line 121
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p2

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p2
.end method
