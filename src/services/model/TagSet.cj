/**
 * Copyright 2024 Primeton Information Technologies, Inc.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
package obs4cj. services.model

public class TagSet {
    private var tags = Option<ArrayList<Tag>>.None

    public func getTags() {
        if (tags.isNone()) {
            tags = ArrayList<Tag>()
        }
        return tags
    }

    /**
         * Add a tag.
         *
         * @param key
         *            Tag key
         * @param value
         *            Tag value
         * @return Newly added tag
         */
    public func addTag(key: String, value: String) {
        var t = Tag(key, value)
        this.getTags().getOrThrow().append(t)
        return t
    }

    /**
         * Delete a tag.
         *
         * @param key
         *            Tag key
         * @param value
         *            Tag value
         * @return Deleted tag
         */
    public func removeTag(key: String, value: String) {
        var t = Tag(key, value)
        var newTags = ArrayList<Tag>()
        for (tag in this.getTags().getOrThrow()) {
            if (!refEq(tag, t)) {
                newTags.append(tag)
            }
        }
        this.getTags().getOrThrow().clear()
        this.getTags().getOrThrow().appendAll(newTags)

        //this.getTags().getOrThrow().removeIf( tag  ->  refEq(tag,t) )

        return t
    }

    /**
         * Delete a tag.
         *
         * @param key
         *            Tag key
         * @return Deleted tag
         */
    public func removeTagByKey(key: String) {
        if (this.tags.isNone()) {
            return Option<ArrayList<Tag>>.None
        }
        for (t in this.tags.getOrThrow()) {
            if (t.getKey() == key) {
                this.removeTag(t.getKey(), t.getValue())
                return t
            }
        }
        return Option<ArrayList<Tag>>.None
    }
}
