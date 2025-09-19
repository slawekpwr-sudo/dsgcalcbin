.class public Lcom/youdao/sdk/chdict/other/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Ljava/lang/String;

.field public static final b:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const-string v0, "ancientWord"

    const-string v1, "wordBasic"

    const-string v2, "wordNet"

    const-string v3, "hh"

    const-string v4, "baike"

    .line 16
    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/chdict/other/b;->a:[Ljava/lang/String;

    const-string v1, "ancientWords"

    const-string v2, "wordsBasic"

    const-string v3, "wordsNet"

    const-string v4, "idiom"

    const-string v5, "hh"

    const-string v6, "baike"

    const-string v7, "classicalHint3_0"

    .line 19
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/chdict/other/b;->b:[Ljava/lang/String;

    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/youdao/sdk/chdict/DictListener;)V
    .locals 2

    const-string v0, "ChDictor"

    if-nez p1, :cond_0

    const-string p0, "listener can not be null!"

    .line 32
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 36
    :cond_0
    invoke-static {}, Lcom/youdao/sdk/app/Auth;->isOfflineAuth()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "This application may be not init or authorized,please use YouDaoApplication init"

    .line 39
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 40
    invoke-interface {p1, p0, v0}, Lcom/youdao/sdk/chdict/DictListener;->onError(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 44
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/youdao/sdk/chdict/other/c;

    invoke-direct {v1, p0, p1}, Lcom/youdao/sdk/chdict/other/c;-><init>(Ljava/lang/String;Lcom/youdao/sdk/chdict/DictListener;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 54
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
