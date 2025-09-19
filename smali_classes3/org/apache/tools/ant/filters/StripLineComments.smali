.class public final Lorg/apache/tools/ant/filters/StripLineComments;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "StripLineComments.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/filters/StripLineComments$Comment;
    }
.end annotation


# static fields
.field private static final COMMENTS_KEY:Ljava/lang/String; = "comment"


# instance fields
.field private comments:Ljava/util/Vector;

.field private line:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 68
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    .line 57
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/StripLineComments;->comments:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    .line 57
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/StripLineComments;->comments:Ljava/util/Vector;

    const/4 p1, 0x0

    .line 60
    iput-object p1, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    return-void
.end method

.method private getComments()Ljava/util/Vector;
    .locals 1

    .line 162
    iget-object v0, p0, Lorg/apache/tools/ant/filters/StripLineComments;->comments:Ljava/util/Vector;

    return-object v0
.end method

.method private initialize()V
    .locals 4

    .line 186
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/StripLineComments;->getParameters()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 188
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 189
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "comment"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 190
    iget-object v2, p0, Lorg/apache/tools/ant/filters/StripLineComments;->comments:Ljava/util/Vector;

    aget-object v3, v0, v1

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private setComments(Ljava/util/Vector;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lorg/apache/tools/ant/filters/StripLineComments;->comments:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addConfiguredComment(Lorg/apache/tools/ant/filters/StripLineComments$Comment;)V
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/apache/tools/ant/filters/StripLineComments;->comments:Ljava/util/Vector;

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/StripLineComments$Comment;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .locals 1

    .line 176
    new-instance v0, Lorg/apache/tools/ant/filters/StripLineComments;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/StripLineComments;-><init>(Ljava/io/Reader;)V

    .line 177
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/StripLineComments;->getComments()Ljava/util/Vector;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/StripLineComments;->setComments(Ljava/util/Vector;)V

    const/4 p1, 0x1

    .line 178
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/StripLineComments;->setInitialized(Z)V

    return-object v0
.end method

.method public read()I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/StripLineComments;->getInitialized()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 94
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/StripLineComments;->initialize()V

    .line 95
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/StripLineComments;->setInitialized(Z)V

    :cond_0
    const/4 v0, -0x1

    .line 100
    iget-object v2, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    .line 101
    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 102
    iget-object v2, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 103
    iput-object v3, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    goto :goto_3

    .line 105
    :cond_1
    iget-object v2, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    goto :goto_3

    .line 108
    :cond_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/StripLineComments;->readLine()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    .line 109
    iget-object v1, p0, Lorg/apache/tools/ant/filters/StripLineComments;->comments:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    .line 111
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    if-eqz v2, :cond_5

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_4

    .line 113
    iget-object v5, p0, Lorg/apache/tools/ant/filters/StripLineComments;->comments:Ljava/util/Vector;

    invoke-virtual {v5, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 114
    iget-object v6, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 115
    iput-object v3, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 120
    :cond_4
    :goto_2
    iget-object v2, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    if-nez v2, :cond_5

    .line 122
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/StripLineComments;->readLine()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    goto :goto_0

    .line 128
    :cond_5
    iget-object v1, p0, Lorg/apache/tools/ant/filters/StripLineComments;->line:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 129
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/StripLineComments;->read()I

    move-result v0

    :cond_6
    :goto_3
    return v0
.end method
