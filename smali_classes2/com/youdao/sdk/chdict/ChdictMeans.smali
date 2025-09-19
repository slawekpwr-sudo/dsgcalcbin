.class public Lcom/youdao/sdk/chdict/ChdictMeans;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private examLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/ExamLine;",
            ">;"
        }
    .end annotation
.end field

.field private translate:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getExamLines()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/ExamLine;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ChdictMeans;->examLines:Ljava/util/List;

    return-object v0
.end method

.method public getTranslate()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ChdictMeans;->translate:Ljava/lang/String;

    return-object v0
.end method

.method public setExamLines(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/ExamLine;",
            ">;)V"
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lcom/youdao/sdk/chdict/ChdictMeans;->examLines:Ljava/util/List;

    return-void
.end method

.method public setTranslate(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/youdao/sdk/chdict/ChdictMeans;->translate:Ljava/lang/String;

    return-void
.end method
