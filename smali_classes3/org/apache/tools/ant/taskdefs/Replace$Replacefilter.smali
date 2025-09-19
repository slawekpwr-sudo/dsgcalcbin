.class public Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;
.super Ljava/lang/Object;
.source "Replace.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Replace;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Replacefilter"
.end annotation


# instance fields
.field private inputBuffer:Ljava/lang/StringBuffer;

.field private outputBuffer:Ljava/lang/StringBuffer;

.field private property:Ljava/lang/String;

.field private replaceValue:Ljava/lang/String;

.field private final synthetic this$0:Lorg/apache/tools/ant/taskdefs/Replace;

.field private token:Ljava/lang/String;

.field private value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/taskdefs/Replace;)V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    .line 110
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->outputBuffer:Ljava/lang/StringBuffer;

    return-void
.end method

.method private replace()I
    .locals 4

    .line 285
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 288
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v0

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replaceValue:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3}, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;

    .line 290
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replaceValue:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v0

    .line 291
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 292
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Replace;->access$304(Lorg/apache/tools/ant/taskdefs/Replace;)I

    goto :goto_0

    :cond_0
    return v1
.end method


# virtual methods
.method flush()V
    .locals 3

    .line 273
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replace()I

    .line 275
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->outputBuffer:Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 276
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    return-void
.end method

.method getOutputBuffer()Ljava/lang/StringBuffer;
    .locals 1

    .line 233
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->outputBuffer:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method public getProperty()Ljava/lang/String;
    .locals 1

    .line 224
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    return-object v0
.end method

.method public getReplaceValue()Ljava/lang/String;
    .locals 2

    .line 164
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 165
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$100(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/util/Properties;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 166
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Ljava/lang/String;

    if-eqz v0, :cond_1

    return-object v0

    .line 168
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$200(Lorg/apache/tools/ant/taskdefs/Replace;)Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 169
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$200(Lorg/apache/tools/ant/taskdefs/Replace;)Lorg/apache/tools/ant/taskdefs/Replace$NestedString;

    move-result-object v0

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Replace$NestedString;->getText()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const-string v0, ""

    return-object v0
.end method

.method public getToken()Ljava/lang/String;
    .locals 1

    .line 189
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Ljava/lang/String;

    return-object v0
.end method

.method process()Z
    .locals 4

    .line 257
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    .line 258
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replace()I

    move-result v0

    .line 259
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 260
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->outputBuffer:Ljava/lang/StringBuffer;

    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2, v0}, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 261
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v2, v0}, Ljava/lang/StringBuffer;->delete(II)Ljava/lang/StringBuffer;

    const/4 v0, 0x1

    return v0

    :cond_0
    return v2
.end method

.method setInputBuffer(Ljava/lang/StringBuffer;)V
    .locals 0

    .line 245
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->inputBuffer:Ljava/lang/StringBuffer;

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    return-void
.end method

.method public setToken(Ljava/lang/String;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Ljava/lang/String;

    return-void
.end method

.method public validate()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->token:Ljava/lang/String;

    if-eqz v0, :cond_6

    const-string v1, ""

    .line 124
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 131
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->value:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Either value or property can be specified, but a replacefilter element cannot have both."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 138
    :cond_1
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 140
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$000(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 148
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$100(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/util/Properties;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Replace;->access$100(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/util/Properties;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 150
    :cond_2
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "property \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->property:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\" was not found in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->this$0:Lorg/apache/tools/ant/taskdefs/Replace;

    invoke-static {v1}, Lorg/apache/tools/ant/taskdefs/Replace;->access$000(Lorg/apache/tools/ant/taskdefs/Replace;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 152
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 144
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The replacefilter\'s property attribute can only be used with the replacetask\'s propertyFile attribute."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->getReplaceValue()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Replace$Replacefilter;->replaceValue:Ljava/lang/String;

    return-void

    .line 127
    :cond_5
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "The token attribute must not be an empty string."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_6
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "token is a mandatory attribute of replacefilter."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
