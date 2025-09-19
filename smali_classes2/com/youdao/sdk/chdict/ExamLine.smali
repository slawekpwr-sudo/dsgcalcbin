.class public Lcom/youdao/sdk/chdict/ExamLine;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private highlight:Z

.field private text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getText()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ExamLine;->text:Ljava/lang/String;

    return-object v0
.end method

.method public isHighlight()Z
    .locals 1

    .line 14
    iget-boolean v0, p0, Lcom/youdao/sdk/chdict/ExamLine;->highlight:Z

    return v0
.end method

.method public setHighlight(Z)V
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/youdao/sdk/chdict/ExamLine;->highlight:Z

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/youdao/sdk/chdict/ExamLine;->text:Ljava/lang/String;

    return-void
.end method
