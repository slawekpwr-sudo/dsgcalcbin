.class public Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;
.super Lorg/apache/tools/ant/input/InputRequest;
.source "MultipleChoiceInputRequest.java"


# instance fields
.field private choices:Ljava/util/Vector;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Vector;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/input/InputRequest;-><init>(Ljava/lang/String;)V

    .line 29
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;->choices:Ljava/util/Vector;

    if-eqz p2, :cond_0

    .line 41
    iput-object p2, p0, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;->choices:Ljava/util/Vector;

    return-void

    .line 39
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "choices must not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getChoices()Ljava/util/Vector;
    .locals 1

    .line 48
    iget-object v0, p0, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;->choices:Ljava/util/Vector;

    return-object v0
.end method

.method public isInputValid()Z
    .locals 2

    .line 55
    iget-object v0, p0, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;->choices:Ljava/util/Vector;

    invoke-virtual {p0}, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;->getInput()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;->getInput()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/apache/tools/ant/input/MultipleChoiceInputRequest;->getDefaultValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method
