.class public Lorg/apache/tools/ant/types/PatternSet$NameEntry;
.super Ljava/lang/Object;
.source "PatternSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/types/PatternSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NameEntry"
.end annotation


# instance fields
.field private ifCond:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private final synthetic this$0:Lorg/apache/tools/ant/types/PatternSet;

.field private unlessCond:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/types/PatternSet;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->this$0:Lorg/apache/tools/ant/types/PatternSet;

    return-void
.end method

.method private valid(Lorg/apache/tools/ant/Project;)Z
    .locals 2

    .line 108
    iget-object v0, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->ifCond:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return v1

    .line 110
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->unlessCond:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public evalName(Lorg/apache/tools/ant/Project;)Ljava/lang/String;
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->valid(Lorg/apache/tools/ant/Project;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setIf(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->ifCond:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->name:Ljava/lang/String;

    return-void
.end method

.method public setUnless(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->unlessCond:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 120
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 121
    iget-object v1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->name:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, "noname"

    .line 122
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 124
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 126
    :goto_0
    iget-object v1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->ifCond:Ljava/lang/String;

    if-nez v1, :cond_1

    iget-object v1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->unlessCond:Ljava/lang/String;

    if-eqz v1, :cond_3

    :cond_1
    const-string v1, ":"

    .line 127
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 130
    iget-object v1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->ifCond:Ljava/lang/String;

    if-eqz v1, :cond_2

    const-string v1, "if->"

    .line 131
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 132
    iget-object v1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->ifCond:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, ";"

    goto :goto_1

    :cond_2
    const-string v1, ""

    .line 135
    :goto_1
    iget-object v2, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->unlessCond:Ljava/lang/String;

    if-eqz v2, :cond_3

    .line 136
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "unless->"

    .line 137
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 138
    iget-object v1, p0, Lorg/apache/tools/ant/types/PatternSet$NameEntry;->unlessCond:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 142
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
